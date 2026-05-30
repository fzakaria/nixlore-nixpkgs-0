From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash_extender: add Darwin to badPlatforms
Date: Sat, 30 May 2026 10:21:06 +0000
Message-ID: <521438.c4582524838@nixpkgs.nixlore.dev>
In-Reply-To: <521438@nixpkgs.nixlore.dev>
References: <521438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521438#issuecomment-4582524838
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified the drop on `x86_64-linux`: clean removal. The `aliases.nix` throw alias resolves to the intended message (`hash_extender is unmaintained and has been removed`), top-level eval is unaffected (spot-checked `hello`), and a tree-wide search finds no remaining references to `hash_extender` other than the throw alias.

Disclosure: verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-linux; results reviewed by me.
