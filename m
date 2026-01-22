From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] balatro-mod-manager: init at 0.3.8
Date: Thu, 22 Jan 2026 07:28:54 +0000
Message-ID: <482559.c3782944390@nixpkgs.nixlore.dev>
In-Reply-To: <482559@nixpkgs.nixlore.dev>
References: <482559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482559#issuecomment-3782944390
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rust part of the source build should be easy enough, but it seems upstream uses Bun, which is a bit more difficult to compile in Nixpkgs because we don't have standard build hooks for Bun, only Yarn and NPM. You should copy code from [`pkgs.opencode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opencode/package.nix#L232), which is also written with Bun and has a similar monorepo style to `balatro-mod-manager`.
