From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: Remove BIOS boot partition
Date: Thu, 12 Mar 2026 19:06:48 +0000
Message-ID: <499070.c4049310110@nixpkgs.nixlore.dev>
In-Reply-To: <499070@nixpkgs.nixlore.dev>
References: <499070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499070#issuecomment-4049310110
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note: none of the above discussion should be construed to block any efforts to improve the installer's current behavior regarding grub+btrfs installations. The broader points about longer term goals only serve as constraints that must be considered; e.g. if we're going to have a BIOS `/boot` it should be FAT. Action to improve issues between grub and btrfs that is within those constraints should move forward, though I would still like to see some explanation as to what those issues are)
