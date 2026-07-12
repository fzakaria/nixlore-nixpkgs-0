From: "vinnyduke" <vinnyduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python314Packages.netdata-pandas: ModuleNotFoundError: No module named 'pkg_resources'
Date: Sun, 12 Jul 2026 00:19:44 +0000
Message-ID: <540909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540909
X-GitHub-Login: vinnyduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`python314Packages.netdata-pandas` build fails with `ModuleNotFoundError: No module named 'pkg_resources'`.

Same root cause as #540545 (Python 3.14 + setuptools 82 removed `pkg_resources`).

## Steps To Reproduce
```
nix build .#python314Packages.netdata-pandas
```

## Build log
```
ModuleNotFoundError: No module named 'pkg_resources'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540909
