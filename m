From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: pnpm_10_29_2 -> pnpm_10
Date: Mon, 29 Jun 2026 04:40:36 +0000
Message-ID: <536306.rc3489357594@nixpkgs.nixlore.dev>
In-Reply-To: <536306.patch.9b7c7978e8be@nixpkgs.nixlore.dev>
References: <536306@nixpkgs.nixlore.dev> <536306.patch.9b7c7978e8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536306#discussion_r3489357594
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_10_29_2;
> +    pnpm = pnpm_10;
>      fetcherVersion = 3;

```suggestion
    fetcherVersion = 4;
```
and update the hash
