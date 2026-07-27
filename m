From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Mon, 27 Jul 2026 07:23:10 +0000
Message-ID: <453904.rc3655146854@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.cf4f58613374@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.cf4f58613374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r3655146854
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
> @@ -0,0 +1,130 @@
> [...]
> +  PackageFileOut,
> +  PathString,
> +} from "../types.d.ts";
> +import { addPrefix } from "../utils.ts";
> +
> +/**
> + * we need to keep these headers for the manifest.json later
> + * see readme.me -> `manifest.json`

```suggestion
 * see readme.md -> `manifest.json`
```
