From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picolisp: 24.3.30 -> 26.9.25
Date: Thu, 03 Dec 2026 17:13:06 +0000
Message-ID: <588375.rc4788463629@nixpkgs.nixlore.dev>
In-Reply-To: <588375.patch.cb12559ac482@nixpkgs.nixlore.dev>
References: <588375@nixpkgs.nixlore.dev> <588375.patch.cb12559ac482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588375#discussion_r4788463629
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picolisp/package.nix b/pkgs/by-name/pi/picolisp/package.nix
> @@ -13,10 +13,10 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "PicoLisp";
> -  version = "24.3.30";
> +  version = "26.9.25";
>    src = fetchurl {
> -    url = "https://www.software-lab.de/picoLisp-24.3.tgz";
> -    sha256 = "sha256-FB43DAjHBFgxdysoLzBXLxii52a2CCh1skZP/RTzfdc=";
> +    url = "https://software-lab.de/picoLisp-26.9.tgz";

is this url stable?
