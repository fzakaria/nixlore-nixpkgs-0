From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Tue, 30 Jun 2026 15:12:39 +0000
Message-ID: <505348.c4845077257@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4845077257
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped the init target from 0.1.10 to the current upstream release **0.2.0** (no reviewer had picked this up yet, so packaging the latest release directly). Only `package.nix` changed: `version`, `src` hash, and `cargoHash`. Rebuilt locally on aarch64-darwin — binary, man1 + man5 pages (now including `smux last`/`smux prune`), zsh completion, and the tmux/fzf/zoxide PATH wrapper all verified; `nixfmt` passes. History is still the two rebased commits, no merge commit.
