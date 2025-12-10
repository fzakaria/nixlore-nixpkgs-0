From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 10 Dec 2025 13:51:17 +0000
Message-ID: <453904.rc2606744629@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.d19ba00c0ce1@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.d19ba00c0ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2606744629
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
> @@ -0,0 +1,879 @@
> [...]
> +Deno will read this header and fetch the `.d.ts` file at the `<url>` and add
> +that file to the local cache folder.
> +
> +Deno will recursively fetch all imported `.d.ts` files in that
> +entrypoint-`.d.ts` file.
> +
> +The `<url>` can be a relative path, which then has to be resolved respective to
> +the URL, the fetch call was made to.

Probably best to move this to an issue or a comment on this pr instead of a readme
