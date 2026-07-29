From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmsdos: fix version
Date: Wed, 29 Jul 2026 11:31:42 +0000
Message-ID: <546924.rc3673770175@nixpkgs.nixlore.dev>
In-Reply-To: <546924.patch.69a3135a113b@nixpkgs.nixlore.dev>
References: <546924@nixpkgs.nixlore.dev> <546924.patch.69a3135a113b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546924#discussion_r3673770175
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmsdos/package.nix b/pkgs/by-name/dm/dmsdos/package.nix
> @@ -8,7 +8,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dmsdos";
> -  version = "unstable-2021-02-06";
> +  version = "0-unstable-2021-02-06";

```suggestion
  version = "0.9.2.3-unstable-2021-02-06";
```
