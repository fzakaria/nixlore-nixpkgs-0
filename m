From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: modernize
Date: Wed, 15 Jul 2026 20:29:27 +0000
Message-ID: <540637.rc3590539021@nixpkgs.nixlore.dev>
In-Reply-To: <540637.rc3589017167@nixpkgs.nixlore.dev>
References: <540637@nixpkgs.nixlore.dev> <540637.rc3589017167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540637#discussion_r3590539021
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/package.nix b/pkgs/by-name/ka/kalamine/package.nix
> @@ -31,6 +35,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>  
>    pythonImportsCheck = [ "kalamine" ];
>  
> +  disabledTestPaths = [
> +    "tests/test_macos.py" # requires a file not included in the src tree
> +  ];

nice catch. thanks
