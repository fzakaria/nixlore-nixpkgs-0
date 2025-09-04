From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlykey: migrate to buildNpmPackage
Date: Thu, 04 Sep 2025 08:39:54 +0000
Message-ID: <440092.patch.70c8650ae1ad@nixpkgs.nixlore.dev>
In-Reply-To: <440092@nixpkgs.nixlore.dev>
References: <440092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440092/commits/70c8650ae1ad9bfe294e0346a0c9f2d488c042ee
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/onlykey/default.nix       |  119 +-
 pkgs/tools/security/onlykey/generate.sh       |    5 -
 pkgs/tools/security/onlykey/node-packages.nix | 6952 -----------------
 pkgs/tools/security/onlykey/onlykey.nix       |   33 -
 pkgs/tools/security/onlykey/package.json      |    3 -
 pkgs/top-level/all-packages.nix               |    2 +-
 6 files changed, 60 insertions(+), 7054 deletions(-)
 delete mode 100755 pkgs/tools/security/onlykey/generate.sh
 delete mode 100644 pkgs/tools/security/onlykey/node-packages.nix
 delete mode 100644 pkgs/tools/security/onlykey/onlykey.nix
 delete mode 100644 pkgs/tools/security/onlykey/package.json

[nixlore: this patch is 266029 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/onlykey/default.nix b/pkgs/tools/security/onlykey/default.nix
diff --git a/pkgs/tools/security/onlykey/generate.sh b/pkgs/tools/security/onlykey/generate.sh
diff --git a/pkgs/tools/security/onlykey/node-packages.nix b/pkgs/tools/security/onlykey/node-packages.nix
diff --git a/pkgs/tools/security/onlykey/onlykey.nix b/pkgs/tools/security/onlykey/onlykey.nix
diff --git a/pkgs/tools/security/onlykey/package.json b/pkgs/tools/security/onlykey/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/70c8650ae1ad9bfe294e0346a0c9f2d488c042ee.patch
