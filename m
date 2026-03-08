From: "joey-commits" <joey-commits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Calamares FileSystemType Chooser
Date: Sun, 08 Mar 2026 01:15:38 +0000
Message-ID: <457135.c4017850335@nixpkgs.nixlore.dev>
In-Reply-To: <457135@nixpkgs.nixlore.dev>
References: <457135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457135#issuecomment-4017850335
X-GitHub-Login: joey-commits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking through the partition module, I can't see a way forward to retain:
- a boot partition in bios mode at /boot
- an efi partition that is also mounted at /boot, while avoiding an empty ext4 partition in efi mode

with existing tooling in Calamares. I think the way forward may be to create two copies of partition.conf and write a script that copies the correct one into the configuration based on whether bios or efi system is booted. If you have any better ideas, please let me know, as I really hope that I am missing something here.
