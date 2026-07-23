From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy_2: fix for test failure on i686
Date: Thu, 23 Jul 2026 09:11:58 +0000
Message-ID: <544098.rc3636908198@nixpkgs.nixlore.dev>
In-Reply-To: <544098.rc3636810645@nixpkgs.nixlore.dev>
References: <544098@nixpkgs.nixlore.dev> <544098.rc3636810645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544098#discussion_r3636908198
X-GitHub-Login: andresilva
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

Updated.
