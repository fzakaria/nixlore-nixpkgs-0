From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.{clipboard,yafg}: init
Date: Fri, 17 Apr 2026 18:22:26 +0000
Message-ID: <508938.rc3102401817@nixpkgs.nixlore.dev>
In-Reply-To: <508938.patch.b93ca56853e3@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev> <508938.patch.b93ca56853e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938#discussion_r3102401817
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:

I think it would be nice to use the dependencies this plugin has as inputs, don't you think?
