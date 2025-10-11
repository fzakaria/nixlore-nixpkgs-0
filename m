From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 11 Oct 2025 19:30:22 +0000
Message-ID: <449939.c3393611454@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393611454
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem using;
- A Surface Pro 9 with a [surface-kernel based on 6.17](https://github.com/NixOS/nixos-hardware/pull/1637)
- zfs (`pkgs.zfs_unsable`) with zfs native encryption
- impermanence
- systemd-boot
- no secureboot
