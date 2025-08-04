From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:37:08 +0000
Message-ID: <430180.rc2251090080@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251090080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcptrack/package.nix b/pkgs/by-name/tc/tcptrack/package.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      inherit (src.meta) homepage;
> -    description = "libpcap based program for live TCP connection monitoring";
> +    description = "Libpcap based program for live TCP connection monitoring";

Same here: `libpcap` != `Libpcap`, imho.
