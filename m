From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cnvkit: fix build error and failing tests
Date: Tue, 05 Aug 2025 21:56:40 +0000
Message-ID: <431215.rc2255426666@nixpkgs.nixlore.dev>
In-Reply-To: <431215.patch.f2abb2fbc865@nixpkgs.nixlore.dev>
References: <431215@nixpkgs.nixlore.dev> <431215.patch.f2abb2fbc865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431215#discussion_r2255426666
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -3,58 +3,29 @@
> [...]
> -  # tests
> -  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pomegranate";
> -  version = "1.1.2";
> +  version = "1.1.0";

Why exactly are you downgrading the package?
If really needed, please do it in a dedicated commit.
