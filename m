From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: add optional wrapping with filter utils; add optional `gnugrep` replacement symlinks
Date: Tue, 21 Oct 2025 20:33:22 +0000
Message-ID: <443087.rc2449630884@nixpkgs.nixlore.dev>
In-Reply-To: <443087.rc2449204633@nixpkgs.nixlore.dev>
References: <443087@nixpkgs.nixlore.dev> <443087.rc2449204633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443087#discussion_r2449630884
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugrep/package.nix b/pkgs/by-name/ug/ugrep/package.nix
> @@ -40,28 +62,68 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +              pandoc
> +              exiftool
> +            ])
> +          )
> +        }"
> +      done
> +    ''
> +    + optionalString (createGrepReplacementLinks) ''

Fixed.
