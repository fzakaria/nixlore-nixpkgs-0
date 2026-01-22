From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_installer:_sd-image-aarch64:_confusing_split_between_generi?= =?utf-8?q?c_and_Raspberry_Pi=E2=80=93specific_SD_image_modules?=
Date: Thu, 22 Jan 2026 20:21:05 +0000
Message-ID: <482740.c3786519357@nixpkgs.nixlore.dev>
In-Reply-To: <482740@nixpkgs.nixlore.dev>
References: <482740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482740#issuecomment-3786519357
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm not involved with the NixOS project as I was back then. Though a few quick notes:

 - `sd-image-aarch64.nix` ***is*** generic, but it might have been better named `sd-image-aarch64-for-u-boot-extlinux-compatible-boot.nix`.
 - Its Raspberry Pi firmware partition, as documented via the many comments, is an affordance for the most awkward platform people would be likely to deal with.

The AArch64 SD image already (should) work just fine on any system where you already have a U-Boot, or where you can add the U-Boot to the SD image.

This is not meant to discourage you from exploring the problem space, only to explain the rationale for how things are currently.
