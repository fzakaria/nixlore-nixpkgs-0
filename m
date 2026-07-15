From: "0x-xnum" <0x-xnum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtkeychain: fix build on Qt6
Date: Wed, 15 Jul 2026 15:28:19 +0000
Message-ID: <542271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542271
X-GitHub-Login: 0x-xnum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #542249

The upstream version 0.17.0 replaced the `BUILD_WITH_QT6` option with a `BUILD_WITH_QT5` option, defaulting to Qt6. The Nixpkgs derivation was still passing the old flag, causing the Qt6 build to fail. This PR updates the CMake flags to properly set `BUILD_WITH_QT5` based on the target Qt version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542271
base-commit: 81fbb8bf0c7e8936afe9eb49e1f7b32eb5f1e9d2
