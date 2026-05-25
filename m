From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fuse: add umount.fuse helper script
Date: Mon, 25 May 2026 18:09:55 +0000
Message-ID: <524072.c4536249875@nixpkgs.nixlore.dev>
In-Reply-To: <524072@nixpkgs.nixlore.dev>
References: <524072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524072#issuecomment-4536249875
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I don't think this is an issue.

It is not for me. I'm recording it here in case someone else wonders why this doesn't work.

> Creating those would also require an SUID `mount` in the same context, which we also don't have for systemd.

Yes both mount and umount are supposed to be SUID:  https://github.com/util-linux/util-linux/blob/eee2e7f2cfb158599609fad8d831105d68a6ed8d/meson.build#L1966
