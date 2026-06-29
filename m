From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: pnpm_9 -> pnpm_10
Date: Mon, 29 Jun 2026 04:38:57 +0000
Message-ID: <536515.rc3489353801@nixpkgs.nixlore.dev>
In-Reply-To: <536515.patch.54cb2d597e01@nixpkgs.nixlore.dev>
References: <536515@nixpkgs.nixlore.dev> <536515.patch.54cb2d597e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536515#discussion_r3489353801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -37,7 +37,7 @@ rustPlatform.buildRustPackage {
>        version
>        src
>        ;
> -    pnpm = pnpm_9;
> +    pnpm = pnpm_10;
>      fetcherVersion = 3;

```suggestion
    fetcherVersion = 4;
```
and update the hash
