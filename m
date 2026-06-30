From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Tue, 30 Jun 2026 07:58:49 +0000
Message-ID: <505348.c4841173630@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4841173630
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current `master` and tidied up for review:

- Cleaned the history to two commits (`maintainers: add aietes`, `smux: init at 0.1.10`) — the earlier merge commit that was failing `Lint / commits` is gone.
- Resolved the merge conflict (no more `2.status: merge conflict`).
- Bumped 0.1.8 → 0.1.10 (latest upstream tag), with updated `src` hash and `cargoHash`.
- Added `__structuredAttrs = true;` to satisfy `nixpkgs-vet` (NPV-166) for new packages.

Built locally on aarch64-darwin: the `smux` binary runs (`smux 0.1.10`), zsh completion, man pages (man1 + man5), and the `tmux`/`fzf`/`zoxide` PATH wrapper are all produced. `nixpkgs-vet` and `nixfmt` pass.

This is my first nixpkgs contribution — it's a small, self-contained leaf package and should be ready for review. Thanks in advance to anyone who can take a look!
