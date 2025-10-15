From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.immutabledict: 4.2.1 -> 4.2.2
Date: Wed, 15 Oct 2025 00:50:40 +0000
Message-ID: <452113.rc2430846679@nixpkgs.nixlore.dev>
In-Reply-To: <452113.patch.d0e42d4d6096@nixpkgs.nixlore.dev>
References: <452113@nixpkgs.nixlore.dev> <452113.patch.d0e42d4d6096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452113#discussion_r2430846679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/immutabledict/default.nix b/pkgs/development/python-modules/immutabledict/default.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>      owner = "corenting";
>      repo = "immutabledict";
>      tag = "v${version}";
> -    hash = "sha256-v2oOzvAa8KONZDQuxouai2B9d1RY4kZG/px2wl0KAyM=";
> +    hash = "sha256-ymzOSPVe0Z82FAgVIagY9lyNiMiubXjSBnXIEwzwC20=";
>    };
>  
>    nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
