From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdup: 1.1.15 -> 1.1.16-unstable-2024-03-05
Date: Fri, 26 Jun 2026 14:51:51 +0000
Message-ID: <534126.rc3482177438@nixpkgs.nixlore.dev>
In-Reply-To: <534126.rc3479780806@nixpkgs.nixlore.dev>
References: <534126@nixpkgs.nixlore.dev> <534126.rc3479780806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534126#discussion_r3482177438
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdup/package.nix b/pkgs/by-name/rd/rdup/package.nix
> @@ -5,29 +5,38 @@
> [...]
> +  pcre2,
> +  coreutils,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "rdup";
> -  version = "1.1.15";
> +  version = "1.1.16-unstable-2024-03-05";

https://github.com/miekg/rdup/commit/e5467afa3b2c0e8d2686090665eb5bfccf398f15 is titled "Release 1.1.16", it just wasn't properly tagged
