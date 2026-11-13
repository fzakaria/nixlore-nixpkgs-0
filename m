From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Fri, 13 Nov 2026 16:57:33 +0000
Message-ID: <586824.rc4566195280@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4565362721@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4565362721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4566195280
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
> @@ -78,7 +78,8 @@ buildPythonPackage rec {
>    prePatch = ''
>      substituteInPlace setup.py \
>        --replace-fail "/usr/include/openjpeg" "${openjpeg.dev}/include/openjpeg" \
> -      --replace-fail "/usr/include/jxrlib" "${jxrlib}/include/jxrlib"
> +      --replace-fail "/usr/include/jxrlib" "${jxrlib}/include/jxrlib" \
> +      --replace-fail "'bmp'," "'bmp', 'ccitt',"

Or you can rebase this branch to staging
