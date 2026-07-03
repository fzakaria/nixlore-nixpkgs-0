From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/fixed-point-arguments: add an example of wrapping with transformDrv and miscelaneous fixes
Date: Fri, 03 Jul 2026 12:35:47 +0000
Message-ID: <537881.rc3519872603@nixpkgs.nixlore.dev>
In-Reply-To: <537881.patch.1c8c1cc2a796@nixpkgs.nixlore.dev>
References: <537881@nixpkgs.nixlore.dev> <537881.patch.1c8c1cc2a796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537881#discussion_r3519872603
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -65,3 +74,72 @@ To apply extra changes to the result derivation, pass `transformDrv` to `lib.ext
> [...]
> +lib.extendMkDerivation {
> +  constructDrv = stdenvNoCC.mkDerivation;
> +
> +  excludeDrvArgNames = [
> +    "bar"
> +  ];
> +
> +  extendDrvArgs =

Can we find a realistic & working example that is a minimal fetcher FOD?
