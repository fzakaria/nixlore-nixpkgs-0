From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Tue, 27 Jan 2026 20:47:12 +0000
Message-ID: <484501.rc2733769132@nixpkgs.nixlore.dev>
In-Reply-To: <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2733769132
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mpv.nix b/nixos/modules/programs/mpv.nix
> @@ -0,0 +1,257 @@
> [...]
> +
> +  mpvPackage =
> +    if cfg.scripts == [ ] then cfg.package else pkgs.mpv.override { inherit (cfg) scripts; };
> +
> +in
> +{
> +  meta.maintainers = [
> +    # TODO (cc thiagokokada chuangzhu)

@thiagokokada @chuangzhu 

I'd like to port your MPV module to NixOS proper so I can apply my MPV config system-wide.

1. Does this seem reasonable to you?
2. I'm happy to maintain this module here, but I figured I'd ping you first given that it's entirely your code.
