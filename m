From: "H3rmt" <H3rmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: wrap program
Date: Sun, 05 Oct 2025 12:44:49 +0000
Message-ID: <448360.rc2404467690@nixpkgs.nixlore.dev>
In-Reply-To: <448360.rc2403633064@nixpkgs.nixlore.dev>
References: <448360@nixpkgs.nixlore.dev> <448360.rc2403633064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448360#discussion_r2404467690
X-GitHub-Login: H3rmt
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

I did not know that you could just set gappsWrapperArgs instead of directly wrapping
