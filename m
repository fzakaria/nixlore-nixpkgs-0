From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emerge: 2.8.1 -> 3.0.0
Date: Wed, 05 Aug 2026 00:57:04 +0000
Message-ID: <549353.patch.a24b1f9b3f6c@nixpkgs.nixlore.dev>
In-Reply-To: <549353@nixpkgs.nixlore.dev>
References: <549353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549353/commits/a24b1f9b3f6ce70d4cf4026097684f382159ece4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emerge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
index 810182d8afbb..6e825d62d1c5 100644
--- a/pkgs/development/python-modules/emerge/default.nix
+++ b/pkgs/development/python-modules/emerge/default.nix
@@ -61,7 +61,7 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "emerge";
-  version = "2.8.1";
+  version = "3.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -69,7 +69,7 @@ buildPythonPackage (finalAttrs: {
     owner = "FennisRobert";
     repo = "EMerge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TArhxtPAGEmPI4L+/pgy+RhV9atAZ5Ig0TkUDoV+eXQ=";
+    hash = "sha256-gsigwzaPs1KmsPvu0wdglLl+2VYRMnrrKGVmZzJjLIY=";
   };
 
   postPatch = ''
