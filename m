From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: resolve missing AM_GNU_GETTEXT_VERSION build failure
Date: Sat, 30 May 2026 10:17:48 +0000
Message-ID: <523652.c4582518387@nixpkgs.nixlore.dev>
In-Reply-To: <523652@nixpkgs.nixlore.dev>
References: <523652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523652#issuecomment-4582518387
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on `x86_64-darwin` (`nix-build -A gnome2.gtksourceview`), producing `gtksourceview-2.10.5`.

For cross-reference, the alternative fix in #521903 (the autoreconf approach) *also* builds cleanly on x86_64-darwin. Both fixes resolve the failure, so dropping the package (#522127) doesn't appear necessary on build grounds — it's a question of which approach maintainers prefer.

Disclosure: build verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-darwin; results reviewed by me.
