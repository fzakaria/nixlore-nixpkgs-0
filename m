From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11: catch -> catch2
Date: Thu, 21 Aug 2025 13:13:07 +0000
Message-ID: <431558.rc2291025638@nixpkgs.nixlore.dev>
In-Reply-To: <431558.rc2290867744@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev> <431558.rc2290867744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558#discussion_r2291025638
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -99,6 +100,10 @@ buildPythonPackage rec {
>      "test_cross_module_exception_translator"
>    ];
>  
> +  postInstallCheck = ''
> +    make cpptest

the subtests might run parallel, but i guess it doesn't matter too much anyways
