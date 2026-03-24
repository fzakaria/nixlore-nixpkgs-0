From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 259.5 -> 260.1
Date: Tue, 24 Mar 2026 22:41:29 +0000
Message-ID: <501049.c4121887667@nixpkgs.nixlore.dev>
In-Reply-To: <501049@nixpkgs.nixlore.dev>
References: <501049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049#issuecomment-4121887667
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit is already on master, so I'll rebase to remove it here.

Creating the alias makes sense because that's actually what systemd also does, we just don't get the alias because we don't act on the `Install` section of units. So I think it may be better indeed to just create the alias in nixos too and reduce the diff.

I'll do both in the morning.
