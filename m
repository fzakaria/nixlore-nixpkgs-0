From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phd2: fix build, use system libraries
Date: Sat, 11 Oct 2025 09:20:38 +0000
Message-ID: <450835.rc2422662925@nixpkgs.nixlore.dev>
In-Reply-To: <450835.rc2422546718@nixpkgs.nixlore.dev>
References: <450835@nixpkgs.nixlore.dev> <450835.rc2422546718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450835#discussion_r2422662925
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phd2/package.nix b/pkgs/by-name/ph/phd2/package.nix
> @@ -25,24 +30,40 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-GnT/tyk975caqESBSu4mdX5IWGi5O+RljLSd+CwoGWo=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/OpenPHDGuiding/phd2/commit/0927de6c8943fae7161457008b989bf72a05c638.patch?full_index=1";

done
