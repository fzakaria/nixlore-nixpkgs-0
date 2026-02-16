From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space-station-14-launcher: 0.36.1 -> 0.37.1; add coca to maintainers
Date: Mon, 16 Feb 2026 15:26:20 +0000
Message-ID: <481724.c3909077380@nixpkgs.nixlore.dev>
In-Reply-To: <481724@nixpkgs.nixlore.dev>
References: <481724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481724#issuecomment-3909077380
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this change needs to be backported alongside #476596 as significantly older launcher versions explicitly tell you to update the launcher, and 0.36.1 is now too old to be used. I'm not sure on the exact procedure for backporting two PRs at once apart from just waiting for the first one to get backported and then the other, but hopefully that can be done in one PR.
