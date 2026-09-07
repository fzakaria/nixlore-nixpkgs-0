From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 07 Sep 2026 09:24:58 +0000
Message-ID: <559907.rc3948341362@nixpkgs.nixlore.dev>
In-Reply-To: <559907.rc3937678609@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.rc3937678609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3948341362
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
> @@ -40,7 +40,8 @@ buildPythonPackage (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail " --template=maint_tools/templates/index.html" ""
> +      --replace-fail " --template=maint_tools/templates/index.html" "" \
> +      --replace-fail "scikit-learn>=1.5.0,!=1.7.0,!=1.9.0" "scikit-learn>=1.5.0,!=1.7.0"

fixed
