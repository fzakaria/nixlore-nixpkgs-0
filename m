From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.9.0 -> 2.9.1
Date: Sat, 14 Nov 2026 19:36:29 +0000
Message-ID: <581860.rc4575351621@nixpkgs.nixlore.dev>
In-Reply-To: <581860.patch.8fb7b3eace11@nixpkgs.nixlore.dev>
References: <581860@nixpkgs.nixlore.dev> <581860.patch.8fb7b3eace11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581860#discussion_r4575351621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -15,12 +15,12 @@
>  
>  buildPythonPackage rec {
>    pname = "dnspython";
> -  version = "2.9.0";
> +  version = "2.9.1";
>    pyproject = true;
>  
>    src = fetchPypi {

Can we switch to `fetchFromGitHub`, which is preferred over `fetchPypi`?
