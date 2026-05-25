From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fuse: add umount.fuse helper script
Date: Mon, 25 May 2026 17:39:02 +0000
Message-ID: <524072.c4536093025@nixpkgs.nixlore.dev>
In-Reply-To: <524072@nixpkgs.nixlore.dev>
References: <524072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524072#issuecomment-4536093025
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won't help with systemd user mount unit referencing fstab user mounts as those would still require a SUID enabled `umount` like regular distros.

I don't think this is an issue. Creating those would also require an SUID `mount` in the same context, which we also don't have for systemd.
