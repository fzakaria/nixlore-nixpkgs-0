From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez-headers: 5.86 -> 5.87
Date: Tue, 04 Aug 2026 05:01:29 +0000
Message-ID: <549023.rc3709590960@nixpkgs.nixlore.dev>
In-Reply-To: <549023.patch.908e18dc6e28@nixpkgs.nixlore.dev>
References: <549023@nixpkgs.nixlore.dev> <549023.patch.908e18dc6e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549023#discussion_r3709590960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -32,23 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    })
> -    (fetchpatch2 {
> -      name = "fix-btctl-noninteractive-regression-2";
> -      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=21e13976f2e375d701b8b7032ba5c1b2e56c305f";
> -      hash = "sha256-JrdmYiC+U0KeMP8oVg12Z8CvkMEKWBVgiiUACx0E7dY=";
> -    })
> -    (fetchpatch2 {
> -      name = "support-libical-4.0.patch";

5.87 has libical 4.0 support (https://github.com/bluez/bluez/releases/tag/5.87)
