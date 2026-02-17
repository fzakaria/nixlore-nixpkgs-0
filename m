From: "evanlhatch" <evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] greptimedb: init at 1.0.0-rc.1
Date: Tue, 17 Feb 2026 23:48:28 +0000
Message-ID: <491552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491552
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

This PR adds `greptimedb`, a cloud-native unified observability database for metrics, logs, and traces.

## About

GreptimeDB is a time-series database designed for cloud-native observability, supporting metrics, logs, and traces in a single unified database.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested using sandboxing
- [x] Tested basic functionality
- [x] Fits CONTRIBUTING.md
- [x] Package name follows naming conventions
- [x] Added myself as maintainer
- [x] Formatted with `nix fmt`

## Package Information

- **Version**: 1.0.0-rc.1
- **License**: Apache-2.0
- **Platform**: Linux x86_64
- **Type**: Pre-built binary
- **Homepage**: https://greptime.com
- **Upstream**: https://github.com/GreptimeTeam/greptimedb

## Build verification

```bash
$ nix-build -A greptimedb
/nix/store/...-greptimedb-1.0.0-rc.1

$ ./result/bin/greptime --version
# Works as expected
```

## Additional notes

- Uses pre-built binary from upstream releases
- Currently Linux x86_64 only (can add other platforms later)
- RC version - stable 1.0 should be released soon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491552
base-commit: 4648a9ff341acaa6cca58a3547b29574543a76d7
