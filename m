From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.hailo8, hailo8-firmware: fix installation and modernize
Date: Tue, 24 Nov 2026 17:56:39 +0000
Message-ID: <592652.rc4684288477@nixpkgs.nixlore.dev>
In-Reply-To: <592652.patch.c5260eca71c8@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev> <592652.patch.c5260eca71c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652#discussion_r4684288477
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
> @@ -50,8 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>    };
>  
> -  __structuredAttrs = true;
> -

Moving to Kbuild does not explain moving this attribute. It is deliberately down here.
