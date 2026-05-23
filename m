From: "jmmaloney4" <jmmaloney4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.markitdown: update to 0.1.5
Date: Sat, 23 May 2026 19:46:26 +0000
Message-ID: <523451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523451
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump `python3Packages.markitdown` from 0.1.4 to 0.1.5.
- Refresh the GitHub source hash for the `v0.1.5` release tarball.

## Validation
- `nix build .#python3Packages.markitdown.src --no-link --print-out-paths`
- `nix eval --raw .#python3Packages.markitdown.version`
- Attempted `nix build .#python3Packages.markitdown -L`, but it exceeded the 10 minute tool limit while building the dependency-heavy onnxruntime chain.

## Risk
- Low. This is a version/hash bump only; the source layout remains `packages/markitdown`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523451
base-commit: 265c93e151a8a3226f4541d48be67bcfa6f7c065
