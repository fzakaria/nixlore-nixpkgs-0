From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Tue, 03 Nov 2026 22:19:18 +0000
Message-ID: <568049.rc4461127651@nixpkgs.nixlore.dev>
In-Reply-To: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4461127651
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,75 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> +```
> +
> +#### `lib.licenses.AND [ ... ]` {#lib.licenses.AND}
> +
> +If the user must simultaneously abide by the rules of two or more licenses, use `AND`.
> +
> +```nix
> +# GPL-2.0-only AND CC-by-30

```suggestion
# GPL-2.0-only AND CC-BY-3.0
```
