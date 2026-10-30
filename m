From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Fri, 30 Oct 2026 20:15:37 +0000
Message-ID: <568049.rc4428074974@nixpkgs.nixlore.dev>
In-Reply-To: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4428074974
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,62 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> +
> +    # GPL-2.0-only AND CC-by-30
> +    lib.licenses.AND [ lib.licenses.gpl2Only lib.licenses.cc-by-30 ]
> +
> +#### `lib.licenses.WITH license exception` {#lib.licenses.WITH}
> +
> +If the license text is modified from the original, this operator should be used.
> +Common license exceptions are included in `lib.licenses`.

```suggestion
If the license text is modified from the original, use `WITH`.
Common license exceptions are included in `lib.licenses`.
```
