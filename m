From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultbrowser: unstable-2020-07-23 -> 1.1-unstable-2024-09-04
Date: Thu, 06 Nov 2025 20:08:49 +0000
Message-ID: <459051.rc2500660404@nixpkgs.nixlore.dev>
In-Reply-To: <459051.patch.15fdd147c640@nixpkgs.nixlore.dev>
References: <459051@nixpkgs.nixlore.dev> <459051.patch.15fdd147c640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459051#discussion_r2500660404
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defaultbrowser/package.nix b/pkgs/by-name/de/defaultbrowser/package.nix
> @@ -3,16 +3,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "kerma";
>      repo = "defaultbrowser";
> -    rev = "d2860c00dd7fbb5d615232cc819d7d492a6a6ddb";
> -    sha256 = "sha256-SelUQXoKtShcDjq8uKg3wM0kG2opREa2DGQCDd6IsOQ=";
> +    rev = "ad812c4e678a1e1f04cc44b8ab6d1ed5b8733359";
> +    sha256 = "sha256-lZgIfbvTxlxlEh/NvNonZ1fVvcFynXWW1Fu2f9FIWiU=";

and
```suggestion
    hash = "sha256-lZgIfbvTxlxlEh/NvNonZ1fVvcFynXWW1Fu2f9FIWiU=";
```
(the hash format is still the same, only attr name)
