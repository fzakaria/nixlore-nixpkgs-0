From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Fri, 13 Nov 2026 11:56:16 +0000
Message-ID: <585531.rc4562962634@nixpkgs.nixlore.dev>
In-Reply-To: <585531.rc4549822202@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.rc4549822202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4562962634
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddx/package.nix b/pkgs/by-name/dd/ddx/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ninja,
> +  pkg-config,
> +  blas,
> +  lapack,
> +  python3,
> +}:
> +
> +assert blas.isILP64 == lapack.isILP64;

Checked that. Contrary to the rest of the tight binding stuff it does not work with ILP64. Fixed
