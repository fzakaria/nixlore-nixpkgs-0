From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.zha: 1.1.2 -> 1.3.0
Date: Sat, 02 May 2026 00:41:12 +0000
Message-ID: <515610.rc3175715448@nixpkgs.nixlore.dev>
In-Reply-To: <515610.patch.5ad3d77d17ba@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev> <515610.patch.5ad3d77d17ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610#discussion_r3175715448
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = [
> +    "test_connect"

Add a comment with the reason.
