From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aonsoku: 0.9.1 -> 0.10.2
Date: Sun, 08 Feb 2026 22:53:11 +0000
Message-ID: <473896.rc2780000272@nixpkgs.nixlore.dev>
In-Reply-To: <473896.patch.ef639063db02@nixpkgs.nixlore.dev>
References: <473896@nixpkgs.nixlore.dev> <473896.patch.ef639063db02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473896#discussion_r2780000272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
> @@ -1,68 +1,120 @@
> [...]
> -    pnpm = pnpm_8;
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      ;
> +    pnpm = pnpm_9;
>      fetcherVersion = 1;

```suggestion
    fetcherVersion = 3;
```
This should fix the different hashes on darwin.
