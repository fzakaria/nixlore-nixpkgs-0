From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Sun, 04 Oct 2026 16:31:41 +0000
Message-ID: <566013.c5982114944@nixpkgs.nixlore.dev>
In-Reply-To: <566013@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#issuecomment-5982114944
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO [this proposed note](https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4178285578) doesn't do the downsides of changing the inode ratio justice (e.g. 1.6% can be a lot for some, but little for others), and for me the "sane default" is ext4's default.

From my experience inodes being full only becomes a problem for installs with <40GB  disk space, which are the lowest tiers on all cloud providers -- so it does apply to some but not even close to all.

With this change we tackle a problem by creating another one. I'd be in favour of adding documentation on the problem itself not shifting it.
