From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sun, 24 May 2026 13:18:16 +0000
Message-ID: <510698.rc3294672745@nixpkgs.nixlore.dev>
In-Reply-To: <510698.rc3201181285@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.rc3201181285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3294672745
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -494,6 +494,47 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +
> +    Definitions can be provided in two formats, which may be mixed via `lib.mkMerge`, `imports`, etc:
> +
> +    - **List format**: `[ { a = 1; } { b = 2; } ]` — each element must be a single-attribute attribute set.
> +      Elements may be wrapped in `lib.mkOrder` (or `lib.mkBefore`/`lib.mkAfter`) to control ordering;
> +      unwrapped elements use the default order priority.
> +
> +    - **Attribute set format**: `{ a = lib.mkOrder 100 1; b = 2; }` — each name-value pair becomes a single-attribute attribute set in the output.

It seems we don't add any usage examples for types in general; which is very unfortunate. Can be fixed later, with reworking types reference docs.
