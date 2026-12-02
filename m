From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] removeBinaryBlobsHook: init
Date: Wed, 02 Dec 2026 23:12:47 +0000
Message-ID: <596565.rc4777461597@nixpkgs.nixlore.dev>
In-Reply-To: <596565.patch.724c49fe439a@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.patch.724c49fe439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4777461597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202231247.efV22miD8ay9ouvSTdX8GjI2QmduKJhijqq-g5K35fw@z>

> diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
> @@ -23,6 +23,8 @@ buildPythonPackage rec {
>  
>    doCheck = stdenv.hostPlatform.system == "x86_64-linux" && stdenv.hostPlatform.isGnu;
>  
> +  dontRemoveBinaryBlobs = true; # vendored binary blobs used for testing only

Can we allow specific paths instead?
