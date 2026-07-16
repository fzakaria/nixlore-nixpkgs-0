From: "Biswa96" <Biswa96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopxd2: 3.2.2 -> 3.2.3
Date: Thu, 16 Jul 2026 15:01:45 +0000
Message-ID: <532063.rc3596575659@nixpkgs.nixlore.dev>
In-Reply-To: <532063.rc3596500418@nixpkgs.nixlore.dev>
References: <532063@nixpkgs.nixlore.dev> <532063.rc3596500418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532063#discussion_r3596575659
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopxd2/default.nix b/pkgs/development/python-modules/autopxd2/default.nix
> @@ -34,6 +35,13 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  # real_headers tests download headers at runtime
> +  # libclang tests need clang2 python module
> +  pytestFlags = [
> +    "-m"
> +    "not real_headers and not libclang"
> +  ];

I have added the changes. Thanks.
