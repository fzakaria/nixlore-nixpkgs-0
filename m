From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: 3.1.1 -> 3.2.2
Date: Sat, 11 Oct 2025 11:43:51 +0000
Message-ID: <439667.c3393231133@nixpkgs.nixlore.dev>
In-Reply-To: <439667@nixpkgs.nixlore.dev>
References: <439667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439667#issuecomment-3393231133
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is failing due to sandbox, generic.nix already have `__darwinAllowLocalNetworking = true;` though.
same for #450966 and #439668
I noticed on older PRs this was considered fine so I guess no worries unless stance on that changed.
