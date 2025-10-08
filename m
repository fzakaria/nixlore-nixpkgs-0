From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsignal-protocol-c: fix build with cmake 4
Date: Wed, 08 Oct 2025 15:03:50 +0000
Message-ID: <449924.rc2414182051@nixpkgs.nixlore.dev>
In-Reply-To: <449924.rc2413871906@nixpkgs.nixlore.dev>
References: <449924@nixpkgs.nixlore.dev> <449924.rc2413871906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449924#discussion_r2414182051
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsignal-protocol-c/package.nix b/pkgs/by-name/li/libsignal-protocol-c/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ openssl ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Thank you. Updated.
