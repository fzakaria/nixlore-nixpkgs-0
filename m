From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.{clipboard,yafg}: init
Date: Sat, 18 Apr 2026 06:37:25 +0000
Message-ID: <508938.rc3104732456@nixpkgs.nixlore.dev>
In-Reply-To: <508938.rc3102401817@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev> <508938.rc3102401817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938#discussion_r3104732456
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

Umm... you're right :sob: 

I think we might want to have that. I'll open an issue for discussion...
