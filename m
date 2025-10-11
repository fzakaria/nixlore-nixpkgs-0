From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Sat, 11 Oct 2025 15:28:42 +0000
Message-ID: <449871.rc2422960012@nixpkgs.nixlore.dev>
In-Reply-To: <449871.rc2422927432@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev> <449871.rc2422927432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#discussion_r2422960012
X-GitHub-Login: sikmir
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

Rev is the same `87cf12a30f3a0f10f313aab8e54999ca69b753af`, I'm just about proper version naming `1.6.8-unstable-2025-07-12`.
