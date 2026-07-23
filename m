From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy_2: fix for test failure on i686
Date: Thu, 23 Jul 2026 08:57:54 +0000
Message-ID: <544098.rc3636810645@nixpkgs.nixlore.dev>
In-Reply-To: <544098.patch.a453e9151ef8@nixpkgs.nixlore.dev>
References: <544098@nixpkgs.nixlore.dev> <544098.patch.a453e9151ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544098#discussion_r3636810645
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -52,6 +53,14 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-IriSrnGAZHvJ7m97s12BydNQZDZunCVtRgj/iSgw5Vc=";
>    };
>  
> +  patches = [
> +    # Fix for test failure on i686. Remove with next release.

```suggestion
    # Fix for test failure on i686. Remove with next release. Upstream report:
    # https://github.com/numpy/numpy/issues/32060
    # upstream PR: https://github.com/numpy/numpy/pull/32064
```
