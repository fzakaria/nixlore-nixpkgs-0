From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_installer:_sd-image-aarch64:_confusing_split_between_generi?= =?utf-8?q?c_and_Raspberry_Pi=E2=80=93specific_SD_image_modules?=
Date: Fri, 23 Jan 2026 10:31:20 +0000
Message-ID: <482740.c3789571929@nixpkgs.nixlore.dev>
In-Reply-To: <482740@nixpkgs.nixlore.dev>
References: <482740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482740#issuecomment-3789571929
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean you can have both stdboot and EFI boot on the same image. That's what we do for our Debian EFI images. For upstream U-Boot it will prefer UEFI boot before using stdboot. While on old vendor U-Boot it usually don't have UEFI support but only stdboot.
