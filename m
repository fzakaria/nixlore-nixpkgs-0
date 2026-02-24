From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Tue, 24 Feb 2026 19:23:18 +0000
Message-ID: <484501.rc2849115695@nixpkgs.nixlore.dev>
In-Reply-To: <484501.rc2838361251@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.rc2838361251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2849115695
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mpv.nix b/nixos/modules/programs/mpv.nix
> @@ -0,0 +1,257 @@
> [...]
> +    mkOption
> +    types
> +    ;
> +  inherit (builtins) typeOf stringLength;
> +
> +  cfg = config.programs.mpv;
> +
> +  mpvOption = with types; either str (either int (either bool float));

Done. I've also removed the `with types` in most cases.
