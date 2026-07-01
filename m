From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Wed, 01 Jul 2026 10:40:22 +0000
Message-ID: <505348.c4853449921@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4853449921
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and bumped the packaged version 0.2.2 → 0.3.0 (still unmerged, so I'm keeping the PR on the latest smux release rather than landing a stale version). The init commit is amended in place — history stays two clean commits (`maintainers: add aietes`, `smux: init at 0.3.0`), no merge commits.

New hashes: src `sha256-hRyfa0k9D9872CE5jKgaLe1+umyK2+aacjtknkpO3y8=`, cargoHash `sha256-850mZsS41b3lCFtEE75snc2SzVwMmPgkXxXXk0j2vaU=`. Rebuilt on aarch64-darwin: binary reports `smux 0.3.0`, 14 man1 pages + `smux-config.5`, zsh completion, and the tmux/fzf/zoxide PATH wrapper all verified; `nixfmt` passes.
