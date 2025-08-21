From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11: catch -> catch2
Date: Thu, 21 Aug 2025 12:44:35 +0000
Message-ID: <431558.rc2290950244@nixpkgs.nixlore.dev>
In-Reply-To: <431558.rc2290867744@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev> <431558.rc2290867744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558#discussion_r2290950244
X-GitHub-Login: nim65s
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

There is only one test for CMake, so I don't even know if anything can be parallel
