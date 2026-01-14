From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiorwlock: fix build
Date: Wed, 14 Jan 2026 07:48:02 +0000
Message-ID: <451110.rc2689344851@nixpkgs.nixlore.dev>
In-Reply-To: <451110.patch.8fc59bef52ad@nixpkgs.nixlore.dev>
References: <451110@nixpkgs.nixlore.dev> <451110.patch.8fc59bef52ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451110#discussion_r2689344851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorwlock/default.nix b/pkgs/development/python-modules/aiorwlock/default.nix
> @@ -24,6 +25,13 @@ buildPythonPackage rec {
>  
>    build-system = [ poetry-core ];
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://github.com/aio-libs/aiorwlock/pull/503
    (fetchpatch {
```
