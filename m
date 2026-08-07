From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata-cleaner: 4.0.1 -> 4.0.0
Date: Fri, 07 Aug 2026 19:31:10 +0000
Message-ID: <550287.patch.f9245d4d2bc3@nixpkgs.nixlore.dev>
In-Reply-To: <550287@nixpkgs.nixlore.dev>
References: <550287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550287/commits/f9245d4d2bc34db4d5ebcc0e162da72998f6a048
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metadata-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metadata-cleaner/package.nix b/pkgs/by-name/me/metadata-cleaner/package.nix
index 9d77ab13525b..ddb41c76614d 100644
--- a/pkgs/by-name/me/metadata-cleaner/package.nix
+++ b/pkgs/by-name/me/metadata-cleaner/package.nix
@@ -19,14 +19,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "metadata-cleaner";
-  version = "4.0.1";
+  version = "4.0.0";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "metadatacleaner";
     repo = "metadatacleaner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A8muBAHJUgSjksBWL/wr8WgJFUYyUOj+DE6mmHaKB0E=";
+    hash = "sha256-9e8uH//FtufYUsvule3JirkeHTjDMebruZ3bAYyDVWY=";
   };
 
   nativeBuildInputs = [
