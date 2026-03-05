From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Thu, 05 Mar 2026 23:17:01 +0000
Message-ID: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump `litellm` to `1.81.14`.
- Set `LITELLM_UI_PATH` for the NixOS `services.litellm` unit to a writable state directory, avoiding runtime attempts to rewrite UI assets in the read-only Nix store.

## Test plan
- [x] `nix build .#litellm`
- [ ] `nix build .#nixosTests.litellm`

🤖 Generated with [eca](https://eca.dev)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497015
base-commit: 4d835ee4d14259216ff23a1ef08655c99614e0de
