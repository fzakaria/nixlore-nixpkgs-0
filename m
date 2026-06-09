From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix missing systemd-udev-settle dependency
Date: Tue, 09 Jun 2026 18:53:44 +0000
Message-ID: <529602.c4663020512@nixpkgs.nixlore.dev>
In-Reply-To: <529602@nixpkgs.nixlore.dev>
References: <529602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529602#issuecomment-4663020512
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The section in the wiki with disabling `systemd.services.zfs-mount.enable = false;` was new to me, but seems to be a valid solution. This just never occurred to be an issue to be, because the udev-settle dependency up until 26.05 somehow made this issue not surface to me.
