From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:31:49 +0000
Message-ID: <490985.rc3792641273@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.6695f67de57c@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.6695f67de57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792641273
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1066,3 +1066,75 @@ fetchItchIo {
> [...]
> +                ├── Makefile
> +                ├── geoblock.go
> +                ├── geoblock_test.go
> +                ├── go.mod
> +                └── readme.md
> +```
> +
> +::::

This could use the `demoplugin`, that should be a pretty stable example which won't look out of place in a few years. There's a fetch example in my latest PR comment with the right parameters you can steal, but the `tree` will need to be regenerated
