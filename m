From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Wed, 04 Mar 2026 01:46:59 +0000
Message-ID: <483360.rc2881368785@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2814321128@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2814321128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2881368785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,95 @@
> [...]
> +}:
> +let
> +  cfg = config.services.scx-loader;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.scx-loader = {
> +    enable = lib.mkEnableOption ''

I may had that buffered from a started, earlier review or so 😅
