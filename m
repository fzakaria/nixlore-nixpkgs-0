From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plyfile: set license
Date: Sat, 05 Sep 2026 17:54:29 +0000
Message-ID: <516468.rc3941526525@nixpkgs.nixlore.dev>
In-Reply-To: <516468.rc3181584863@nixpkgs.nixlore.dev>
References: <516468@nixpkgs.nixlore.dev> <516468.rc3181584863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516468#discussion_r3941526525
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
> @@ -36,5 +37,6 @@ buildPythonPackage (finalAttrs: {
>      description = "NumPy-based text/binary PLY file reader/writer for Python";
>      homepage = "https://github.com/dranjan/python-plyfile";
>      maintainers = [ ];
> +    license = lib.licenses.gpl3Only;

Definitely meant to be Plus, see also the header of `plyfile.py`
