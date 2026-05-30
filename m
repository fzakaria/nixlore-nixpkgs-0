From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: fix Darwin build
Date: Sat, 30 May 2026 10:17:38 +0000
Message-ID: <521903.c4582518078@nixpkgs.nixlore.dev>
In-Reply-To: <521903@nixpkgs.nixlore.dev>
References: <521903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521903#issuecomment-4582518078
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on `x86_64-darwin` (`nix-build -A gnome2.gtksourceview`), producing `gtksourceview-2.10.5`.

For cross-reference, the alternative fix in #523652 (the `ACLOCAL_PATH` approach) *also* builds cleanly on x86_64-darwin. So both proposed fixes resolve the failure — which suggests dropping the package (#522127) isn't necessary on build grounds; it's down to which fix is preferred.

Disclosure: build verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-darwin; results reviewed by me.
