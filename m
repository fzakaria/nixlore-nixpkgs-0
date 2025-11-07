From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltztrap2: fix build
Date: Fri, 07 Nov 2025 18:17:14 +0000
Message-ID: <457984.rc2504889937@nixpkgs.nixlore.dev>
In-Reply-To: <457984.patch.2752e97f4cbe@nixpkgs.nixlore.dev>
References: <457984@nixpkgs.nixlore.dev> <457984.patch.2752e97f4cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457984#discussion_r2504889937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
> @@ -35,6 +35,8 @@ buildPythonPackage rec {
>    };
>  
>    postPatch = ''
> +    substituteInPlace external/spglib-1.9.9/CMakeLists.txt \

This lib should probably be devenored
