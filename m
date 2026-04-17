From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.{clipboard,yafg}: init
Date: Fri, 17 Apr 2026 18:23:20 +0000
Message-ID: <508938.rc3102406981@nixpkgs.nixlore.dev>
In-Reply-To: <508938.patch.320f875ac2aa@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev> <508938.patch.320f875ac2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938#discussion_r3102406981
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:

This plugin depends on `wl-copy` or `xclip`, why aren't these dependencies of the plugin (with flags to overwrite for x/wayland support of course)?
