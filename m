From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Fri, 30 Oct 2026 20:10:24 +0000
Message-ID: <568049.rc4428033910@nixpkgs.nixlore.dev>
In-Reply-To: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4428033910
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,62 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> +
> +If the package is covered under multiple licenses, the following license operators should be used.
> +These produce compound licenses, and model the structure of SPDX license expressions.
> +The semantics of these operators are defined in the [SPDX specification][spdx-spec].
> +
> +#### `lib.licenses.OR [ ... ]` {#lib.licenses.OR}
> +
> +If the user is able to choose between two or more licenses, this operator should be used.

```suggestion
If the user is able to choose between two or more licenses, use `OR`.
```
