From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.paddle{ocr,x}: various improvements
Date: Sun, 04 Jan 2026 14:05:55 +0000
Message-ID: <475820.rc2659691288@nixpkgs.nixlore.dev>
In-Reply-To: <475820.rc2656485683@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev> <475820.rc2656485683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820#discussion_r2659691288
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
> @@ -17,57 +17,28 @@
> [...]
>    huggingface-hub,
>    modelscope,
>    aistudio-sdk,
>    nix-update-script,
>  }:
>  
> -let
> -  gputil = buildPythonPackage rec {

> The reason it's being used in a limited area is because the upstream hasn't been maintained for many years.

TBH this change is not the most important change here, but I think it is more correct to make this attribute a public one.
