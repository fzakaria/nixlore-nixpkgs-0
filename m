From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] openafs: Add meta.changelog
Date: Thu, 03 Dec 2026 21:05:37 +0000
Message-ID: <597211.patch.66286af97a01@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/66286af97a0190ee0c97fa258698c68f56a70278
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/module.nix  | 1 +
 pkgs/by-name/op/openafs/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 8a7bd25d22a7..283ac99113f2 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Open AFS client kernel module";
     homepage = "https://www.openafs.org";
+    changelog = "https://www.openafs.org/dl/openafs/${version}/ChangeLog";
     license = lib.licenses.ipl10;
     platforms = lib.platforms.linux;
     maintainers = [
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index 9280dd17cfce..18a47d385e45 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation {
     ];
     description = "Open AFS client";
     homepage = "https://www.openafs.org";
+    changelog = "https://www.openafs.org/dl/openafs/${version}/ChangeLog";
     license = lib.licenses.ipl10;
     platforms = lib.platforms.linux;
     maintainers = [
