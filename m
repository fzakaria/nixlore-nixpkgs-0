From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: ensure kernel-doc.py and split-man.pl are executable for patchShebangs
Date: Mon, 04 Aug 2025 16:21:56 +0000
Message-ID: <430879.rc2251977908@nixpkgs.nixlore.dev>
In-Reply-To: <430879.patch.5b84c7501029@nixpkgs.nixlore.dev>
References: <430879@nixpkgs.nixlore.dev> <430879.patch.5b84c7501029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430879#discussion_r2251977908
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -21,14 +21,17 @@ stdenv.mkDerivation {
>    dontBuild = true;
>    doInstallCheck = true;
>  
> -  postPatch = ''
> -    # Use scripts/kernel-doc.py here, not scripts/kernel-doc because

This comment still feels valuable.
