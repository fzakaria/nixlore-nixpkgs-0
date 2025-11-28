From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Fri, 28 Nov 2025 23:42:59 +0000
Message-ID: <449939.c3590701786@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3590701786
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system stopped booting after updating from 050e09e091117c3d7328c7b2b7b577492c43c134 to 5ae3b07d8d6527c42f17c876e404993199144b6a. To be more specific, systemd gets stuck at "Create System Files and Directories...".

In both commits, I'm using the same exact system configuration:
- nixos-unstable
- Linux Kernel 6.17.8
- systemd-boot 258
- systemd in initrd enabled
- secure boot enabled (lanzaboote)
- btrfs for /, /nix, /home; vFAT for /boot

EDIT: my issue is most likely not related... This issue was opened on Oct 8th, and the commit I mentioned was made only a few days ago... My bad!
