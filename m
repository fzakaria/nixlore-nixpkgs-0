From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 17:10:22 +0000
Message-ID: <509970.rc3088144222@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088144222
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +
> +When set to true, other advanced attributes such as {option}`allowedReferences`, {option}`allowedRequisites`, {option}`disallowedReferences` and {option}`disallowedRequisites`, {option}`maxSize`, and {option}`maxClosureSize` will have no effect.
> +:::
> +
> +See the nix language documentation for examples and more information:
> +  - [advanced-attributes](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-structuredAttrs)
> +  - [builder-execution](https://nix.dev/manual/nix/2.34/store/building.html#builder-execution)
> +  - [structured-attributes](https://nix.dev/manual/nix/2.34/store/derivation/#structured-attrs)

```suggestion
  - [Advanced Derivation Attributes](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-structuredAttrs)
  - [Builder Execution](https://nix.dev/manual/nix/2.34/store/building.html#builder-execution)
  - [Structured Attributes](https://nix.dev/manual/nix/2.34/store/derivation/#structured-attrs)
```
