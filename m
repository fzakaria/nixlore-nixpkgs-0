From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libad9361: fix build for cmake 4
Date: Fri, 10 Oct 2025 07:49:41 +0000
Message-ID: <450307.rc2418808841@nixpkgs.nixlore.dev>
In-Reply-To: <450307.rc2418019975@nixpkgs.nixlore.dev>
References: <450307@nixpkgs.nixlore.dev> <450307.rc2418019975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450307#discussion_r2418808841
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libad9361/package.nix b/pkgs/by-name/li/libad9361/package.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libiio ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/analogdevicesinc/libad9361-iio/pull/133/commits/81e91e78c8736f20efedf28de12820b5750735f4.patch";

Alright, let's use the other PR then for simplicity.
