From: "maxskokov" <maxskokov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ubus: unstable-202-10-17 -> 0-unstable-2025-10-17
Date: Sat, 25 Jul 2026 16:34:15 +0000
Message-ID: <545667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545667
X-GitHub-Login: maxskokov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`ubus` is pinned to revision `60e04048a0e2f3e33651c19e62861b41be4c290f`, whose committer date is **2025-10-17**, but the version string reads `unstable-202-10-17` — the year is missing a digit.

This corrects the date and adopts the `0-unstable-<date>` convention that the sibling OpenWrt packages already follow:

- `libubox` → `0-unstable-2025-10-14`
- `ustream-ssl` → `0-unstable-2025-10-03`

The `0-` prefix also keeps version comparisons ordering correctly against any future tagged release.

No functional change — the source revision and hash are untouched.

## Things done

- Built on platform(s): **x86_64-linux** via `nix-build -A ubus`. Only the `ubus` derivation rebuilds; `ubus` and `ubusd` run and `libubus.so` is installed as before.

cc @mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545667
base-commit: 337eba06129ee933eb1c8b84d20800dd17257726
