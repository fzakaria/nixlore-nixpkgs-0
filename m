From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Sat, 11 Oct 2025 15:24:47 +0000
Message-ID: <449871.rc2422954338@nixpkgs.nixlore.dev>
In-Reply-To: <449871.rc2422927432@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev> <449871.rc2422927432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#discussion_r2422954338
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airspyhf/package.nix b/pkgs/by-name/ai/airspyhf/package.nix
> @@ -7,15 +7,15 @@
>    libusb1,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "airspyhf";
> -  version = "1.6.8";
> +  version = "unstable-2025-07-12";

Perhaps I did something wrong yesterday, I'm trying again right now.
