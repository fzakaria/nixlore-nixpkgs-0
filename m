From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: fix static build
Date: Wed, 14 Oct 2026 02:24:23 +0000
Message-ID: <569515.c6159489546@nixpkgs.nixlore.dev>
In-Reply-To: <569515@nixpkgs.nixlore.dev>
References: <569515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569515#issuecomment-6159489546
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thanks! Both upstream fixes are included in radare2 6.2.4 and sdb 2.5.8. I verified that pkgsStatic.radare2 builds on current master without this patch, and the resulting static binary passes version and basic analysis smoke tests. Closing as superseded by #562537.
