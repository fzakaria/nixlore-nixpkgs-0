From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromit-mpx: fix build on CMake 4.0
Date: Mon, 13 Oct 2025 03:05:26 +0000
Message-ID: <451113.rc2425142474@nixpkgs.nixlore.dev>
In-Reply-To: <451113.rc2423123781@nixpkgs.nixlore.dev>
References: <451113@nixpkgs.nixlore.dev> <451113.rc2423123781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451113#discussion_r2425142474
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
> @@ -30,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-jHw4V2ZvfpT3PUihe/O+9BPsv+udFg5seMbYmxOz8Yk=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # https://github.com/bk138/gromit-mpx/pull/242
> +      url = "https://github.com/bk138/gromit-mpx/pull/242/commits/793fa6e472c8472e064a75eb328947d68d4efe3e.patch?full_index=1";

The patch is merged upstream, I have updated to the merged commit.
