From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages_latest: 5.3 -> 5.4, add recurseIntoAttrs to all-packages
Date: Mon, 12 Jan 2026 14:20:24 +0000
Message-ID: <478532.rc2682484190@nixpkgs.nixlore.dev>
In-Reply-To: <478532.rc2677696088@nixpkgs.nixlore.dev>
References: <478532@nixpkgs.nixlore.dev> <478532.rc2677696088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478532#discussion_r2682484190
X-GitHub-Login: vbgl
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

Thanks, I suggest an other fix there: #479362.
