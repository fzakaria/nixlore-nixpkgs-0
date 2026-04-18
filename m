From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emmylua_{check,ls}: 0.21.0 -> 0.22.0
Date: Sat, 18 Apr 2026 14:21:28 +0000
Message-ID: <511154.rc3105306613@nixpkgs.nixlore.dev>
In-Reply-To: <511154.patch.197661d08c77@nixpkgs.nixlore.dev>
References: <511154@nixpkgs.nixlore.dev> <511154.patch.197661d08c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511154#discussion_r3105306613
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmylua-ls/package.nix b/pkgs/by-name/em/emmylua-ls/package.nix
> @@ -1,24 +1,37 @@
> [...]
>    rustPlatform,
>    versionCheckHook,
>    nix-update-script,
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "emmylua_ls";
> -  version = "0.21.0";
> +  version = "0.22.0";

suggestion: Set 

```nix
src = emmylua-ls.src
```
