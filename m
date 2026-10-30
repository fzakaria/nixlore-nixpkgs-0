From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Fri, 30 Oct 2026 20:14:39 +0000
Message-ID: <568049.rc4428067075@nixpkgs.nixlore.dev>
In-Reply-To: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4428067075
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,62 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> +The semantics of these operators are defined in the [SPDX specification][spdx-spec].
> +
> +#### `lib.licenses.OR [ ... ]` {#lib.licenses.OR}
> +
> +If the user is able to choose between two or more licenses, this operator should be used.
> +
> +    # Apache-2.0 OR MIT
> +    lib.licenses.OR [ lib.licenses.asl20 lib.licenses.mit ]

For consistency with the rest of the docs, and to add an info-string for code highlighting, use fenced code blocks (I can't figure out how to properly escape the fences in gh's suggestion block sorry):

```suggestion
```nix
# Apache-2.0 OR MIT
lib.licenses.OR [ lib.licenses.asl20 lib.licenses.mit ]
```
