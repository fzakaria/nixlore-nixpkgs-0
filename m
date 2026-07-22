From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Wed, 22 Jul 2026 11:49:41 +0000
Message-ID: <542581.rc3629941951@nixpkgs.nixlore.dev>
In-Reply-To: <542581.rc3610350680@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.rc3610350680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3629941951
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1467,7 +1467,6 @@ in
>    # Full disk encryption (root, kernel and initrd encrypted) using GRUB, GPT/UEFI,
>    # LVM-on-LUKS and a keyfile in initrd.secrets to enter the passphrase once
>    fullDiskEncryption = makeInstallerTest "fullDiskEncryption" {
> -    broken = true;

I'm not sure. I've seen slow input issues on NixOS tests before (in Mobile NixOS and/or Phosh?). Would be nice for these to be resolved.
