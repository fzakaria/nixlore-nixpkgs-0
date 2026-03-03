From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmate-server: init at 3.5.1
Date: Tue, 03 Mar 2026 00:16:57 +0000
Message-ID: <496025.patch.c3f282a486c9@nixpkgs.nixlore.dev>
In-Reply-To: <496025@nixpkgs.nixlore.dev>
References: <496025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496025/commits/c3f282a486c9659dcf518eb471ee4c889a4b14d6
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |    1 +
 .../services/monitoring/checkmate-server.nix  |  161 +
 nixos/tests/all-tests.nix                     |    1 +
 nixos/tests/checkmate-server.nix              |   47 +
 .../ch/checkmate-server/package-lock.json     | 8353 +++++++++++++++++
 pkgs/by-name/ch/checkmate-server/package.nix  |   69 +
 6 files changed, 8632 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/checkmate-server.nix
 create mode 100644 nixos/tests/checkmate-server.nix
 create mode 100644 pkgs/by-name/ch/checkmate-server/package-lock.json
 create mode 100644 pkgs/by-name/ch/checkmate-server/package.nix

[nixlore: this patch is 291027 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/monitoring/checkmate-server.nix b/nixos/modules/services/monitoring/checkmate-server.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/checkmate-server.nix b/nixos/tests/checkmate-server.nix
diff --git a/pkgs/by-name/ch/checkmate-server/package-lock.json b/pkgs/by-name/ch/checkmate-server/package-lock.json
diff --git a/pkgs/by-name/ch/checkmate-server/package.nix b/pkgs/by-name/ch/checkmate-server/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c3f282a486c9659dcf518eb471ee4c889a4b14d6.patch
