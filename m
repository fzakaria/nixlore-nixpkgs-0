From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spec-cleaner: 1.3.1 -> 1.3.2
Date: Mon, 23 Nov 2026 17:23:54 +0000
Message-ID: <592197.patch.712cb8a0b4e3@nixpkgs.nixlore.dev>
In-Reply-To: <592197@nixpkgs.nixlore.dev>
References: <592197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592197/commits/712cb8a0b4e35d9cbfe9271c0d21cff0d8266324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spec-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spec-cleaner/package.nix b/pkgs/by-name/sp/spec-cleaner/package.nix
index 7bfff3d4c12d..e65f7681bd70 100644
--- a/pkgs/by-name/sp/spec-cleaner/package.nix
+++ b/pkgs/by-name/sp/spec-cleaner/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spec-cleaner";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rpm-software-management";
     repo = "spec-cleaner";
     tag = "spec-cleaner-${finalAttrs.version}";
-    hash = "sha256-sCFyK6dyOXs3eZshUglSnjyqiH78Ed3ijAFzthSFZ3E=";
+    hash = "sha256-ex+ltPp4bQ101nYETT+vajxUgV5BjnP3vwNkb9pUN54=";
   };
 
   build-system = [ python3Packages.setuptools ];
