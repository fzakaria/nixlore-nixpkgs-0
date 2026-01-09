From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages_latest: 5.3 -> 5.4, add recurseIntoAttrs to all-packages
Date: Fri, 09 Jan 2026 21:41:07 +0000
Message-ID: <478532.rc2677696088@nixpkgs.nixlore.dev>
In-Reply-To: <478532@nixpkgs.nixlore.dev>
References: <478532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478532#discussion_r2677696088
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
> @@ -81,6 +82,11 @@ let
>          version = "8.06.15";
>          sha256 = "sha256-I/y5qr5sasCtlrwxL/Lex79rg0o4tzDMBmQY7MdpU2w=";
>        };
> +      "5.4" = mkNewParam {
> +        version = "8.06.15";
> +        sha256 = "sha256-I/y5qr5sasCtlrwxL/Lex79rg0o4tzDMBmQY7MdpU2w=";
> +        broken = true;
> +      };

This is a bit of a workaround to avoid triggering the throw below. I can rework this entire package if preferred to avoid the throw.
