From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Sun, 15 Feb 2026 12:06:42 +0000
Message-ID: <487610.rc2809133755@nixpkgs.nixlore.dev>
In-Reply-To: <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev> <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#discussion_r2809133755
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    mainProgram = "ultimate-doom-builder";
> +    longDescription = ''
> +      Ultimate Doom Builder is a map editor for Doom, Heretic, Hexen, and Strife.
> +      It is a continuation of Doom Builder 2 with many new features and improvements,
> +      including cross-platform support via Mono.
> +    '';
> +    license = lib.licenses.gpl3Plus;
> +    # x86-only due to SSE intrinsics (xmmintrin.h)

Is there already an upstream issue for the platform limitation?
