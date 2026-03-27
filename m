From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lakectl: 1.79.0 -> 1.80.0
Date: Fri, 27 Mar 2026 13:04:38 +0000
Message-ID: <504096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504096
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- update lakectl from 1.79.0 to 1.80.0
- switch to buildGo126Module because upstream now requires Go >= 1.25.8 via go.work
- refresh vendorHash for the new release and toolchain

## Testing
- `nix build -L --no-link .#lakectl`
- `/nix/store/pg139sncfwjvj82yq5fxy1bklpscqgjy-lakectl-1.80.0/bin/lakectl --version`
- `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD --branch master --no-shell -p lakectl --print-result"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504096
base-commit: ffc18bfa10dce842ca3e6ad567c0765827c20bf6
