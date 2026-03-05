From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gws: init at 0.6.3
Date: Thu, 05 Mar 2026 07:37:40 +0000
Message-ID: <496806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496806
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add new package `gws` (Google Workspace CLI) at `0.6.3`
- package from `googleworkspace/cli` using `rustPlatform.buildRustPackage`
- set `mainProgram = "gws"` and metadata

## Testing
- `nix-build -A gws --no-out-link` (x86_64-linux)

## Notes
- existing packaging was found in NUR (`yasunori0418/nur-packages`) but not in nixpkgs
- updated this PR from the original `0.4.1` submission after upstream released newer tags, latest verified as `v0.6.3` on 2026-03-06

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496806
base-commit: c7802e9cf4c57c8348cca7396b641430e0fd9ec0
