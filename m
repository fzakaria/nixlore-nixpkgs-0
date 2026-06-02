From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwts: 25.09.00 -> 26.07.00, remove kernel module, remove pcre
Date: Tue, 02 Jun 2026 18:48:12 +0000
Message-ID: <505060.rc3343646765@nixpkgs.nixlore.dev>
In-Reply-To: <505060.rc3330501333@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev> <505060.rc3330501333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060#discussion_r3343646765
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
> @@ -19,15 +19,15 @@
> [...]
>    pname = "fwts";
> -  version = "25.09.00";
> +  version = "26.03.00";
>  
>    src = fetchzip {
>      url = "https://fwts.ubuntu.com/release/fwts-V${finalAttrs.version}.tar.gz";
> -    hash = "sha256-OJI2O9MptckmGj4rTrh9haIGaXJOO3er59yIorbgSVw=";
> +    hash = "sha256-w4KIGag+o7XQ9qLE6oJ0EgzwEp4Rq5nSsWPP0oeQ44A=";

solved: use github release like https://wiki.ubuntu.com/FirmwareTestSuite (seems to be the official wiki) recommends
