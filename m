From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boolector: 3.2.3 -> 3.2.4
Date: Mon, 03 Nov 2025 03:05:14 +0000
Message-ID: <457033.rc2485207235@nixpkgs.nixlore.dev>
In-Reply-To: <457033.patch.e28e786c3945@nixpkgs.nixlore.dev>
References: <457033@nixpkgs.nixlore.dev> <457033.patch.e28e786c3945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457033#discussion_r2485207235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boolector/package.nix b/pkgs/by-name/bo/boolector/package.nix
> @@ -45,6 +35,7 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DUSE_LINGELING=YES"
>      "-DBtor2Tools_INCLUDE_DIR=${btor2tools.dev}/include/btor2parser"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

```suggestion
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
```
