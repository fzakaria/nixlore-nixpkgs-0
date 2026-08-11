From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 19:03:32 +0000
Message-ID: <550609.rc3760898874@nixpkgs.nixlore.dev>
In-Reply-To: <550609.r4909788401@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.r4909788401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3760898874
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://github.com/xyproto/tinyxxd";
>      description = "Drop-in replacement and standalone version of the hex dump utility that comes with ViM";
> -    license = [
> +    license = lib.licenses.OR [
>        lib.licenses.mit # or

```suggestion
      lib.licenses.mit
```
Nitpick, but there's no more need to clarify.
