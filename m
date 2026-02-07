From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Sat, 07 Feb 2026 04:24:23 +0000
Message-ID: <487497.c3863548667@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3863548667
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the important part of that is just making sure we don't include it in the initrd if the initrd doesn't include systemd, otherwise closure size goes up for non-systemd initrds.

Otherwise, yes, I think this solution is fine because systemd is already there.
