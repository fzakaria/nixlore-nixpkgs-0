From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 15:28:24 +0000
Message-ID: <521761.rc3267523687@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3266436226@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3266436226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3267523687
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opusfile/package.nix b/pkgs/by-name/op/opusfile/package.nix
> @@ -20,9 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      openssl
> +  ];
> +  propagatedBuildInputs = [
>      libogg

We could simply add `libogg` to `taisei`'s `buildInputs`, this would prevent the mass rebuilds and won't affect other packages.
