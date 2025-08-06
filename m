From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cnvkit: fix build error and failing tests
Date: Wed, 06 Aug 2025 07:55:21 +0000
Message-ID: <431215.rc2256243113@nixpkgs.nixlore.dev>
In-Reply-To: <431215.rc2255426666@nixpkgs.nixlore.dev>
References: <431215@nixpkgs.nixlore.dev> <431215.rc2255426666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431215#discussion_r2256243113
X-GitHub-Login: apraga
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

Good catch ! Not sure why I was using an older version. The test still pass with the new version. I've force-pushed the update.
