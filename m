From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: modernize
Date: Sun, 06 Sep 2026 03:36:12 +0000
Message-ID: <560388.rc3942841576@nixpkgs.nixlore.dev>
In-Reply-To: <560388.rc3942832094@nixpkgs.nixlore.dev>
References: <560388@nixpkgs.nixlore.dev> <560388.rc3942832094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560388#discussion_r3942841576
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcal/package.nix b/pkgs/by-name/bc/bcal/package.nix
> @@ -29,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
>      python3Packages.pytestCheckHook
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
>    enabledTestPaths = [ "test.py" ];

No. nixpkgs-update handles packages from github automatically. no need to add updateScript
