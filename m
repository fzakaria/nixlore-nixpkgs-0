From: "ArthurHeymans" <ArthurHeymans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages.majutsu: update to 0.6.0-unstable-2026-07-23
Date: Sat, 25 Jul 2026 14:20:33 +0000
Message-ID: <545620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545620
X-GitHub-Login: ArthurHeymans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update `emacsPackages.majutsu` to the latest upstream commit.

The updated upstream package declares `consult` and `plz` as dependencies, so
add both to `packageRequires` as well.

## Testing

- Built `emacsPackages.majutsu` with:
  `nix build -f . emacsPackages.majutsu --no-link`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545620
base-commit: d271bcee7ea3e0106c2e4a8de00439c419ee82db
