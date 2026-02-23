From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Mon, 23 Feb 2026 00:19:04 +0000
Message-ID: <455707.rc2838696601@nixpkgs.nixlore.dev>
In-Reply-To: <455707.rc2835858952@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev> <455707.rc2835858952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#discussion_r2838696601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  buildPhase =
> +    let
> +      # https://github.com/MewPurPur/GodSVG/blob/main/export_presets.cfg
> +      preset =
> +        {
> +          "x86_64-linux" = "Linux";
> +        }
> +        .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

I tested it and it builds withone minor change to meta. I could not run it.
