From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: removed outdated test patch for darwin
Date: Sat, 30 May 2026 10:38:42 +0000
Message-ID: <465355.c4582558229@nixpkgs.nixlore.dev>
In-Reply-To: <465355@nixpkgs.nixlore.dev>
References: <465355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465355#issuecomment-4582558229
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on `x86_64-darwin` (`nix-build -A coredns`), producing `coredns-1.13.1`. With the outdated Darwin test patch removed, the **full Go test suite still passes** — every `plugin/...` package reports `ok`, including the areas the old patch used to touch. So the patch does appear to be stale and safe to drop.

Looks ready to take out of draft, if you're happy with it.

Disclosure: build verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-darwin; results reviewed by me.
