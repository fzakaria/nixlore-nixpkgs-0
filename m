From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 01:24:06 +0000
Message-ID: <453904.rc2644554155@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2644554155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -909,6 +909,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    ```nix
> +    { fetchDenoDeps }:
> +    {
> +      my-deps = fetchDenoDeps {
> +        name = "<name>";
> +        denoLock = ./path/to/lockfile;
> +        hash = "<hash>";

```suggestion
        name = "...";
        denoLock = ./path/to/deno.lock;
        hash = "...";
```
lets not use the channel syntax and just use dots like the other examples
