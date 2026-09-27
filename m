From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivsc-firmware: fix version
Date: Sun, 27 Sep 2026 15:43:59 +0000
Message-ID: <561652.rc4115951060@nixpkgs.nixlore.dev>
In-Reply-To: <561652.rc4115950920@nixpkgs.nixlore.dev>
References: <561652@nixpkgs.nixlore.dev> <561652.rc4115950920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561652#discussion_r4115951060
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivsc-firmware/package.nix b/pkgs/by-name/iv/ivsc-firmware/package.nix
> @@ -6,7 +6,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "ivsc-firmware";
> -  version = "unstable-2024-06-14";
> +  version = "0-unstable-2024-06-14";

There is actually some releases: https://github.com/intel/ivsc-firmware/tags
