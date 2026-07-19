From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Sun, 19 Jul 2026 10:11:24 +0000
Message-ID: <542581.rc3610350680@nixpkgs.nixlore.dev>
In-Reply-To: <542581.patch.36a72f6f004f@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.patch.36a72f6f004f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3610350680
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1467,7 +1467,6 @@ in
>    # Full disk encryption (root, kernel and initrd encrypted) using GRUB, GPT/UEFI,
>    # LVM-on-LUKS and a keyfile in initrd.secrets to enter the passphrase once
>    fullDiskEncryption = makeInstallerTest "fullDiskEncryption" {
> -    broken = true;

I wonder what happened here: it wasn't flaky when I added the test and now it fails consistently without the delay. Probably some component got slightly slower than realtime when being emulated.
