From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Fri, 23 Jan 2026 15:41:04 +0000
Message-ID: <483019.rc2721749974@nixpkgs.nixlore.dev>
In-Reply-To: <483019.patch.de7ff2e81eb0@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev> <483019.patch.de7ff2e81eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2721749974
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -28,6 +29,20 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/RTimothyEdwards/magic/commit/a70ca249c3a4e7a256a4482bd887452267c8cd52.patch";
> +      hash = "sha256-sNQDz4/hBtwJeDrOCe+LfJkuaB0zRzX7w1aDv8ZD7Pw=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      python3
>      git

Nit: I am pretty sure that we can replace `git` with `gitMinimal` here.
