From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efitools: Fix cross-compile
Date: Sun, 24 May 2026 21:16:25 +0000
Message-ID: <486185.rc3295315175@nixpkgs.nixlore.dev>
In-Reply-To: <486185.patch.c7d0f5d1100c@nixpkgs.nixlore.dev>
References: <486185@nixpkgs.nixlore.dev> <486185.patch.c7d0f5d1100c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486185#discussion_r3295315175
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efitools/package.nix b/pkgs/by-name/ef/efitools/package.nix
> @@ -23,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>      perlPackages.FileSlurp
>      help2man
> +    buildPackages.openssl
> +    buildPackages.sbsigntool

```suggestion
    openssl
    sbsigntool
```

or does splicing not work here?
