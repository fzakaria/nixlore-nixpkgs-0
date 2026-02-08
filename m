From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guidance: 0.3.1 -> 0.3.2
Date: Sun, 08 Feb 2026 20:37:30 +0000
Message-ID: <488453.patch.6e5e1865fc52@nixpkgs.nixlore.dev>
In-Reply-To: <488453@nixpkgs.nixlore.dev>
References: <488453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488453/commits/6e5e1865fc52b3f72fbb411a031151063f78950a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guidance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guidance/default.nix b/pkgs/development/python-modules/guidance/default.nix
index a99061b9104c..08d51583c095 100644
--- a/pkgs/development/python-modules/guidance/default.nix
+++ b/pkgs/development/python-modules/guidance/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "guidance";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "guidance-ai";
     repo = "guidance";
     tag = finalAttrs.version;
-    hash = "sha256-g0Vb5qcEvGY4S/LzhQvYtLiN1gIDBhPIgdzenSYX7zQ=";
+    hash = "sha256-y4XCBHVxzYGDq/RZ7k2a8JT2i1iXIak+cTUOK6sfgHA=";
   };
 
   build-system = [
