From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Fri, 30 Oct 2026 20:09:25 +0000
Message-ID: <568049.rc4428026714@nixpkgs.nixlore.dev>
In-Reply-To: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4428026714
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,62 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> -These generic options are also available:
>  
> -### `lib.licenses.free`, `"free"` {#lib.licenses.free-free}
> +### Multiple Licenses {#sec-meta-license-multiple}
> +
> +If the package is covered under multiple licenses, the following license operators should be used.
> +These produce compound licenses, and model the structure of SPDX license expressions.
> +The semantics of these operators are defined in the [SPDX specification][spdx-spec].

```suggestion
If the package is covered under multiple licenses, use license operators to produce compound licenses.
These operators model the structure of SPDX license expressions, and their semantics are defined in the [SPDX specification][spdx-spec].
```
