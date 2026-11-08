From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins-community: 2.4.0 -> 2.5.0
Date: Sun, 08 Nov 2026 22:51:21 +0000
Message-ID: <585164.patch.01a346e0540f@nixpkgs.nixlore.dev>
In-Reply-To: <585164@nixpkgs.nixlore.dev>
References: <585164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585164/commits/01a346e0540f7113d50baf9c5c6695a05c77f431
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/buildstream-plugins-community/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
index f35dbe507b76..c215fe071a31 100644
--- a/pkgs/development/python-modules/buildstream-plugins-community/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "buildstream-plugins-community";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "buildstream";
     repo = "buildstream-plugins-community";
     tag = finalAttrs.version;
-    hash = "sha256-bwcVwYgC2cRHjZwHEwFfz8VMxi9qJ0uPq7QWQcbMpv8=";
+    hash = "sha256-Ti77M9S4QzOBrENl4jRufwiqWLLdbr/w4ZQaJc7JEDA=";
   };
 
   build-system = [
