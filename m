From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmputil: 1.1.0 -> 1.2.0
Date: Sat, 29 Aug 2026 09:04:40 +0000
Message-ID: <557637.rc3886106910@nixpkgs.nixlore.dev>
In-Reply-To: <557637.patch.6d6105fb80af@nixpkgs.nixlore.dev>
References: <557637@nixpkgs.nixlore.dev> <557637.patch.6d6105fb80af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557637#discussion_r3886106910
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -32,17 +32,15 @@ rustPlatform.buildRustPackage rec {
>      install -Dm 444 ${blackmagic.src}/driver/99-blackmagic-plugdev.rules $out/lib/udev/rules.d/99-blackmagic-plugdev.rules
>    '';
>  
> -  doCheck = false; # fails at least 1 test

Tests no longer fail
