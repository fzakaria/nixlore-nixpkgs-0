From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-root: 0.15.0-unstable-2026-02-12 -> 0.16.0
Date: Sun, 05 Apr 2026 20:04:29 +0000
Message-ID: <506941.rc3037293708@nixpkgs.nixlore.dev>
In-Reply-To: <506941.patch.9ec3e45cd764@nixpkgs.nixlore.dev>
References: <506941@nixpkgs.nixlore.dev> <506941.patch.9ec3e45cd764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506941#discussion_r3037293708
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
> @@ -14,22 +14,15 @@
> [...]
> +  version = "0.16.0";
>  
>    src = fetchFromGitHub {
>      owner = "u-root";
>      repo = "u-root";
> -    rev = "0f23b8374acf4f00b457c69c13c3fe73dd5bab86";
> -    hash = "sha256-RwEegwzBpw0r0fPyNhB35hyaAcqSt8dUmYf2N5WrpQQ=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
