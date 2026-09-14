From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 23:13:06 +0000
Message-ID: <540351.rc4010406361@nixpkgs.nixlore.dev>
In-Reply-To: <540351.rc4009486926@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.rc4009486926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4010406361
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-segmentation-rs/default.nix b/pkgs/development/python-modules/unicode-segmentation-rs/default.nix
> @@ -2,29 +2,39 @@
> [...]
>    nix-update-script,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "unicode-segmentation-rs";
> -  version = "0.2.4";
> +  version = "0.3.1";

Nah, just didn't pay attention to the new release, fixed
