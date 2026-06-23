From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dropbox-api: 0.1.3 -> 0.1.4
Date: Tue, 23 Jun 2026 18:01:02 +0000
Message-ID: <534683.patch.8369724c8c88@nixpkgs.nixlore.dev>
In-Reply-To: <534683@nixpkgs.nixlore.dev>
References: <534683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534683/commits/8369724c8c8895221e37e11d0b0f04e4fdc8a4e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-dropbox-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-dropbox-api/default.nix b/pkgs/development/python-modules/python-dropbox-api/default.nix
index 234eb501c828..72febd4abe68 100644
--- a/pkgs/development/python-modules/python-dropbox-api/default.nix
+++ b/pkgs/development/python-modules/python-dropbox-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-dropbox-api";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdr99";
     repo = "python-dropbox-api";
     tag = finalAttrs.version;
-    hash = "sha256-J3xgcDULK7Z+2HiarvpV6H+Na80PnfKJcdi3RRUcLzs=";
+    hash = "sha256-Ry2FsatM2pOxcnwdlPr1RFaHCEvbsaa+RAHxpav5leM=";
   };
 
   build-system = [ poetry-core ];
