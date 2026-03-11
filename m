From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qsv: do not update child packages
Date: Wed, 11 Mar 2026 00:28:30 +0000
Message-ID: <498679.patch.3f5fc1c0a298@nixpkgs.nixlore.dev>
In-Reply-To: <498679@nixpkgs.nixlore.dev>
References: <498679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498679/commits/3f5fc1c0a298b6112706326d52aa639f6fedf4af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsvlite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qs/qsvlite/package.nix b/pkgs/by-name/qs/qsvlite/package.nix
index 9e82c69730f2..d53edb8b1aac 100644
--- a/pkgs/by-name/qs/qsvlite/package.nix
+++ b/pkgs/by-name/qs/qsvlite/package.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'qsv' derivation
 { qsv }:
 qsv.override {
   buildFeatures = [ "lite" ];
