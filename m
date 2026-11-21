From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tpnote: 1.27.4 -> 1.27.5
Date: Sat, 21 Nov 2026 15:42:08 +0000
Message-ID: <591365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591365
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Updates `tpnote` from 1.27.4 to 1.27.5, picking up two heading-id fixes and a
blocking-stdin hang fix in this release: https://github.com/getreu/tp-note/releases/tag/v1.27.5

## Testing
- `nix-build -A tpnote` succeeds, including `doCheck` (136 unit + doc tests)
- `versionCheckHook` confirms the built binary reports `1.27.5`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591365
base-commit: fd91c84c91008d1c2de2f268ddd1260d3bd1842f
