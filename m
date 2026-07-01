From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Wed, 01 Jul 2026 08:23:38 +0000
Message-ID: <505348.c4852081349@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4852081349
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to the current upstream release **0.2.2** (still unmerged, packaging the latest). Only `package.nix` changed: `version`, `src` hash, and `cargoHash`. Rebuilt on aarch64-darwin — binary 0.2.2, man1 (14) + man5, zsh completion, and the tmux/fzf/zoxide wrapper all verified; `nixfmt` passes. Still the two rebased commits, no merge commit.
