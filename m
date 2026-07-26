From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensor: fix version
Date: Sun, 26 Jul 2026 11:09:27 +0000
Message-ID: <545816.rc3652345586@nixpkgs.nixlore.dev>
In-Reply-To: <545816.patch.c61decfbb99c@nixpkgs.nixlore.dev>
References: <545816@nixpkgs.nixlore.dev> <545816.patch.c61decfbb99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545816#discussion_r3652345586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensor/package.nix b/pkgs/by-name/te/tensor/package.nix
> @@ -11,7 +11,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "tensor";
> -  version = "unstable-2017-02-21";
> +  version = "0.3-unstable-2017-02-21";
>  
>    src = fetchFromGitHub {
>      owner = "davidar";

I see some other problems with this package: desktop files should not contain absolute paths and desktop items should use copyDesktopItems.
