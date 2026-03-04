From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Wed, 04 Mar 2026 01:21:46 +0000
Message-ID: <494785.rc2881307792@nixpkgs.nixlore.dev>
In-Reply-To: <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2881307792
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -2,48 +2,66 @@
> [...]
> +      GIT_HASH = finalAttrs.src.rev;
>      })
> -    ./0002-fix-network-call.patch
>    ];
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_9;

Any reason why this is unpinned?

https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm
> It is highly recommended to use a pinned version of pnpm (i.e., pnpm_9 or pnpm_10), to increase future reproducibility.
