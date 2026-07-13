From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: fix build by patching out pkg_resources
Date: Mon, 13 Jul 2026 11:12:18 +0000
Message-ID: <541223.rc3570144971@nixpkgs.nixlore.dev>
In-Reply-To: <541223.patch.9ca1c1e56ead@nixpkgs.nixlore.dev>
References: <541223@nixpkgs.nixlore.dev> <541223.patch.9ca1c1e56ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541223#discussion_r3570144971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
> @@ -17,6 +17,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [ ./dont-use-pkg-resources.patch ];

Would be nice if we can also PR that against https://github.com/kha-white/comic-text-detector/blob/master/utils/yolov5_utils.py
