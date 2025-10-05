From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: wrap program
Date: Sun, 05 Oct 2025 13:08:48 +0000
Message-ID: <448360.rc2404477718@nixpkgs.nixlore.dev>
In-Reply-To: <448360.rc2403633064@nixpkgs.nixlore.dev>
References: <448360@nixpkgs.nixlore.dev> <448360.rc2403633064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448360#discussion_r2404477718
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
> @@ -32,6 +36,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +          hyprland.buildInputs
> +          ++ [
> +            hyprland
> +            pixman
> +          ]
> +        )
> +      }
> +  '';

Well, it's only for the packages that are using the gapps wrapper in the first place though :)
