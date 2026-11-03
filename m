From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Tue, 03 Nov 2026 22:32:52 +0000
Message-ID: <568049.rc4461248188@nixpkgs.nixlore.dev>
In-Reply-To: <568049.rc4461107369@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.rc4461107369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4461248188
X-GitHub-Login: Skyb0rg007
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

Let me know if you like my wording
