From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] keyguard: 2.14.2 -> 3.0.4
Date: Sat, 28 Feb 2026 21:34:28 +0000
Message-ID: <495316.patch.750baa14de32@nixpkgs.nixlore.dev>
In-Reply-To: <495316@nixpkgs.nixlore.dev>
References: <495316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495316/commits/750baa14de32ed068e3ba93041d7dd9c1c7c37db
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/crypto.nix     |   30 +
 pkgs/by-name/ke/keyguard/deps.json      | 5559 ++++++++++++-----------
 pkgs/by-name/ke/keyguard/gpg-agent.nix  |   24 +
 pkgs/by-name/ke/keyguard/io.nix         |   26 +
 pkgs/by-name/ke/keyguard/lib-native.nix |   24 +
 pkgs/by-name/ke/keyguard/package.nix    |   39 +-
 pkgs/by-name/ke/keyguard/ssh-agent.nix  |    8 +-
 pkgs/by-name/ke/keyguard/update.sh      |    8 +-
 8 files changed, 3099 insertions(+), 2619 deletions(-)
 create mode 100644 pkgs/by-name/ke/keyguard/crypto.nix
 create mode 100644 pkgs/by-name/ke/keyguard/gpg-agent.nix
 create mode 100644 pkgs/by-name/ke/keyguard/io.nix
 create mode 100644 pkgs/by-name/ke/keyguard/lib-native.nix

[nixlore: this patch is 408741 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ke/keyguard/crypto.nix b/pkgs/by-name/ke/keyguard/crypto.nix
diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
diff --git a/pkgs/by-name/ke/keyguard/gpg-agent.nix b/pkgs/by-name/ke/keyguard/gpg-agent.nix
diff --git a/pkgs/by-name/ke/keyguard/io.nix b/pkgs/by-name/ke/keyguard/io.nix
diff --git a/pkgs/by-name/ke/keyguard/lib-native.nix b/pkgs/by-name/ke/keyguard/lib-native.nix
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
diff --git a/pkgs/by-name/ke/keyguard/ssh-agent.nix b/pkgs/by-name/ke/keyguard/ssh-agent.nix
diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/750baa14de32ed068e3ba93041d7dd9c1c7c37db.patch
