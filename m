From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Tue, 03 Nov 2026 22:17:04 +0000
Message-ID: <568049.rc4461107369@nixpkgs.nixlore.dev>
In-Reply-To: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4461107369
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,75 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> +# Apache-2.0 WITH LLVM-exception
> +lib.licenses.WITH lib.licenses.asl20 lib.licenses.llvm-exception
> +```
> +
> +#### `lib.licenses.PLUS license` {#lib.licenses.PLUS}
> +
> +If the content is licensed under the current version of the license or any later version, use `PLUS`.
> +This does not apply to GPL licenses.

This is pretty vague. Maybe it should say to use the *Plus variants such as gpl3Plus (-or-later) for GNU licenses, which also covers LGPL, AGPL and GFDL, rather than using the PLUS operator.


```suggestion
For GPL licenses, do not use the PLUS operator; instead, use gpl3Plus, which also covers LGPL, AGPL and GFDL licenses.
```
