From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptolyzer: 1.0.0 -> 1.0.2
Date: Thu, 01 Jan 2026 14:24:07 +0000
Message-ID: <475731.rc2656392015@nixpkgs.nixlore.dev>
In-Reply-To: <475731.rc2656073547@nixpkgs.nixlore.dev>
References: <475731@nixpkgs.nixlore.dev> <475731.rc2656073547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475731#discussion_r2656392015
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -56,6 +56,10 @@ buildPythonPackage rec {
>      urllib3
>    ];
>  
> +  pythonRelaxDeps = [
> +    "cryptoparser"

> This makes sense, since it ensures that the package will be built with a subset of packages that is well tested.

My overall opinions towards `pythonRelaxDepsHook` is something to use only when updating dependencies is not possible.
