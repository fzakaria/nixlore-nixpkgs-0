From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Wed, 01 Jul 2026 20:00:33 +0000
Message-ID: <537509.rc3508715551@nixpkgs.nixlore.dev>
In-Reply-To: <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3508715551
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -67,4 +62,8 @@ lib.extendMkDerivation {
>  ```
>  :::
>  
> -If one needs to apply extra changes to the result derivation, pass the derivation transformation function to `lib.extendMkDerivation` as `lib.customisation.extendMkDerivation { transformDrv = drv: ...; }`.
> +If you need to apply extra changes to the result derivation, pass the derivation transformation function to `lib.extendMkDerivation`:

```suggestion
To apply extra changes to the result derivation, pass the derivation transformation function to `lib.extendMkDerivation`:
```
