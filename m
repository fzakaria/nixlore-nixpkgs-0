From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: add versions to unstable tag, add unstable updater
Date: Sun, 22 Feb 2026 22:22:45 +0000
Message-ID: <462998.rc2838583397@nixpkgs.nixlore.dev>
In-Reply-To: <462998.patch.5bc5f034e4d0@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev> <462998.patch.5bc5f034e4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998#discussion_r2838583397
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
> @@ -36,10 +38,17 @@ stdenv.mkDerivation {
>      scdoc
>    ];
>  
> -  buildInputs = [ libusb1 ];
> +  buildInputs = [
> +    libusb1

Theese changes should be in previous commit, otherwise lgtm, thank you
