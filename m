From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/fixed-point-arguments: add an example of wrapping with transformDrv and miscelaneous fixes
Date: Tue, 07 Jul 2026 11:23:39 +0000
Message-ID: <537881.rc3535972655@nixpkgs.nixlore.dev>
In-Reply-To: <537881.rc3519778797@nixpkgs.nixlore.dev>
References: <537881@nixpkgs.nixlore.dev> <537881.rc3519778797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537881#discussion_r3535972655
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -3,6 +3,10 @@
>  `stdenv.mkDerivation` also accepts a [fixed-point function](#function-library-lib.fixedPoints.fix) instead of a plain attribute set:
>  
>  ```nix
> +{
> +  stdetv,

Addressed.
