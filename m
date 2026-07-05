From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install, grub: Failed to install on legacy BIOS machine if root is XFS
Date: Sun, 05 Jul 2026 15:34:42 +0000
Message-ID: <538695.c4886579782@nixpkgs.nixlore.dev>
In-Reply-To: <538695@nixpkgs.nixlore.dev>
References: <538695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538695#issuecomment-4886579782
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the poor maintenance status of Grub in Nixpkgs, I would suggest Limine (`boot.loader.limine`) for those who run into this issue.

Also, I'd like to point out that while the BIOS legacy boot is largely considered obsolete on bare metals, it's still commonly used on cloud servers and VPSes, whose providers usually provision new guests with SeaBIOS instead of OVMF.
