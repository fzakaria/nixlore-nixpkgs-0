From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mole-cleaner: 1.31.0 -> 1.46.0
Date: Mon, 13 Jul 2026 20:06:49 +0000
Message-ID: <541583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541583
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- update mole-cleaner from 1.31.0 to 1.46.0
- expose only the upstream-documented `mo` command and prevent unsupported self-update/removal for Nix installs
- run upstream Go tests, correct the GPL-3.0-only license, and use nix-update automation with `V` tag matching

## Validation

- `nix build -L -f . mole-cleaner`
- `./result/bin/mo --version`
- `./result/bin/mo --help`
- confirmed that `mole` is not public and `mo update` / `mo remove` fail with Nix-specific guidance
- `nix-update --use-update-script mole-cleaner`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541583
base-commit: d62ebcc3dae304e2166e1454322b421a31b03c44
