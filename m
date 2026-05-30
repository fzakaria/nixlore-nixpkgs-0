From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.esig: drop
Date: Sat, 30 May 2026 10:21:02 +0000
Message-ID: <524982.c4582524731@nixpkgs.nixlore.dev>
In-Reply-To: <524982@nixpkgs.nixlore.dev>
References: <524982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524982#issuecomment-4582524731
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified the drop on `x86_64-linux`: clean removal. The `python-aliases.nix` throw alias resolves to the intended message (`'esig' has been removed as it was broken and unmaintained upstream`), the `python3Packages` set still evaluates (spot-checked `requests`), and a tree-wide search finds no remaining references to `esig` other than the throw alias itself.

Disclosure: verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-linux; results reviewed by me.
