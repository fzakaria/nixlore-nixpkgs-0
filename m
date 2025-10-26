From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 18:31:18 +0000
Message-ID: <454427.rc2463959386@nixpkgs.nixlore.dev>
In-Reply-To: <454427.patch.ce0937bc1d8d@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.patch.ce0937bc1d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2463959386
X-GitHub-Login: bjornfor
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

What's the upstream status of this patch? Has it been submitted? Or is there an alternative fix upstream that we can fetchpatch?
