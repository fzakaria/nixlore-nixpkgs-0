From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove deprecated lib functions that had warning for more than 2 years
Date: Wed, 22 Oct 2025 18:02:51 +0000
Message-ID: <454377.rc2452908136@nixpkgs.nixlore.dev>
In-Reply-To: <454377.patch.dc7095a86e0e@nixpkgs.nixlore.dev>
References: <454377@nixpkgs.nixlore.dev> <454377.patch.dc7095a86e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454377#discussion_r2452908136
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -318,27 +318,43 @@
> [...]
> +
> +- `lib.replaceChars` has been removed, it was a deprecated alias of `lib.replaceStrings`.
> +
> +- `lib.readPathsFromFile` has been removed, use a list instead
> +
>  - `lib.mapAttrsFlatten` has been removed, following its deprecation in NixOS 24.11. Use `lib.attrsets.mapAttrsToList` instead.
> 
> +- `lib.strings.isCoercibleToString` has been in favor of either `lib.strings.isStringLike` or `lib.strings.isConvertibleWithToString`. Only use the latter if it needs to return true for null, numbers, booleans and list of similarly coercibles.

```suggestion
- `lib.strings.isCoercibleToString` has been in favor of either `lib.strings.isStringLike` or `lib.strings.isConvertibleWithToString`. Only use the latter if it needs to return true for null, numbers, booleans, or a list of those.
```
