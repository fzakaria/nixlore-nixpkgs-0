From: "Aunib" <Aunib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgmatic: add support for ZFS, BTRFS and LVM snapshots
Date: Thu, 24 Sep 2026 19:14:26 +0000
Message-ID: <430453.c5820564485@nixpkgs.nixlore.dev>
In-Reply-To: <430453@nixpkgs.nixlore.dev>
References: <430453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430453#issuecomment-5820564485
X-GitHub-Login: Aunib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this with btrfs. It seems to work for me (no errors in `journalctl -u borgmatic` and snapshot gone afterwards), but in prior testing I didn't need `NoNewPrivileges = false;` for this result. Maybe its just not needed for my specific setup?
