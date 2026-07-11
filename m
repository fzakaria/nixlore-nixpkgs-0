From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.virtualenv-clone: fix build
Date: Sat, 11 Jul 2026 13:39:53 +0000
Message-ID: <540747.rc3564268654@nixpkgs.nixlore.dev>
In-Reply-To: <540747.patch.792d105f56f7@nixpkgs.nixlore.dev>
References: <540747@nixpkgs.nixlore.dev> <540747.patch.792d105f56f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540747#discussion_r3564268654
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
> @@ -19,6 +20,14 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-qrN74IwLRqiVPxU8gVhdiM34yBmiS/5ot07uroYPDVw=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {

```suggestion
    # https://github.com/edwardgeorge/virtualenv-clone/pull/84
    (fetchpatch2 {
```
Also probably better to vendor the patch since it hasn't been merged
