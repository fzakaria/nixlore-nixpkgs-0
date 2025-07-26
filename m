From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] models-dev: init at 0-unstable-2025-07-14
Date: Sat, 26 Jul 2025 12:36:51 +0000
Message-ID: <426698.c3121755531@nixpkgs.nixlore.dev>
In-Reply-To: <426698@nixpkgs.nixlore.dev>
References: <426698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426698#issuecomment-3121755531
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI is broken ?

No, it’s just that bun behaves differently between release-25.05 (bun 1.2.13) and unstable (bun 1.2.18). I’m not sure where the patch should be included. The patch doesn’t cause any issues in master, but it is only necessary because of the backport. What do you think, should I make a PR to master to fix backporting?
