From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 2026.02.04 -> 2026.07.18
Date: Wed, 23 Sep 2026 19:03:19 +0000
Message-ID: <555841.rc4086196725@nixpkgs.nixlore.dev>
In-Reply-To: <555841.patch.b136bf6c5a45@nixpkgs.nixlore.dev>
References: <555841@nixpkgs.nixlore.dev> <555841.patch.b136bf6c5a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555841#discussion_r4086196725
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
> @@ -59,13 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  doCheck = false;
>  
>    mesonFlags = [
>      "-Ddocs=disabled" # docs do not seem to be installed
> -    (lib.mesonEnable "tests" (
> -      (stdenv.buildPlatform.canExecute stdenv.hostPlatform) && (!stdenv.hostPlatform.isDarwin)
> -    ))
> +    (finalAttrs.finalPackage.doCheck)

```suggestion
```
