From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 18:42:29 +0000
Message-ID: <454427.rc2463963354@nixpkgs.nixlore.dev>
In-Reply-To: <454427.rc2463959386@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.rc2463959386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2463963354
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellarium/package.nix b/pkgs/by-name/st/stellarium/package.nix
> @@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9uQ6u1+dSszmKG8eY6kSXhqsCPRGw6tulCTCrLByIxc=";
>    };
>  
> +  patches = [
> +    ./01-fix-qxlsx-import-qt610.patch

As far as I can tell, there isn’t an upstream patch yet (I haven’t found one). Fedora already has a patch: https://src.fedoraproject.org/rpms/stellarium/raw/27b05de4be4fa44630c38ffed7f19fe6297e0236/f/stellarium-fix-build-against-qt-6-10.patch, and Arch does as well: https://gitlab.archlinux.org/archlinux/packaging/packages/stellarium/-/blob/main/qt-6.10.patch.
