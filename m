From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 4.5 -> 4.5-unstable-2026-04-17
Date: Wed, 13 May 2026 06:58:13 +0000
Message-ID: <519660.rc3232132251@nixpkgs.nixlore.dev>
In-Reply-To: <519660.rc3232081347@nixpkgs.nixlore.dev>
References: <519660@nixpkgs.nixlore.dev> <519660.rc3232081347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519660#discussion_r3232132251
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
> @@ -11,13 +11,17 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "android-file-transfer";
> -  version = "4.5";
> +  version = "4.5-unstable-2026-04-17";

I am confused by
https://github.com/whoozle/android-file-transfer-linux/commit/d5c18820c2bae0656043ca127f4b05b756ea1479
but there is no 4.6 tag in the repo or corresponding release on github
