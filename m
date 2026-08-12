From: "onikmani" <onikmani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] max: init at 26.26.0
Date: Wed, 12 Aug 2026 22:20:04 +0000
Message-ID: <552048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552048
X-GitHub-Login: onikmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add MAX Messenger for x86_64-linux.

MAX is packaged from the official Linux `.deb` release and runs inside
an FHS environment with the required runtime libraries.

## Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A max`
- `NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link .#max`
- `nix flake check --impure --no-build`
- `git diff --cached --check`

The application was also tested locally and launches successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552048
base-commit: 55d6c90c355180f6b1f866d9ff8d336f897ec353
