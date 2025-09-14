From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sun, 14 Sep 2025 15:48:53 +0000
Message-ID: <437972.rc2347404918@nixpkgs.nixlore.dev>
In-Reply-To: <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2347404918
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -290,6 +296,8 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
>          With this option enabled, defining a non-`config` section
>          requires using a function:
>          `the-submodule = { ... }: { options = { ... }; }`.
> +        Note that this behavior does *not* apply to `path` values,
> +        similar to how it does not apply to `function` values.

```suggestion
        Note that this behavior does *not* apply to [path values](https://nix.dev/manual/nix/latest/language/types.html#type-path),
        similar to how it does not apply to [function values](https://nix.dev/manual/nix/latest/language/types.html#type-function).
```

Referring to concepts here instead of code, so linking instead of `` ` `` quoting.
