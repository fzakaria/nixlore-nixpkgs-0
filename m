From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protontricks: 1.12.1 -> 1.13.0
Date: Tue, 12 Aug 2025 14:05:11 +0000
Message-ID: <433104.patch.7028c7ac79ac@nixpkgs.nixlore.dev>
In-Reply-To: <433104@nixpkgs.nixlore.dev>
References: <433104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433104/commits/7028c7ac79ac5b3467ff61e1b40884eecccaeae8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/protontricks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
index fc209fc9b1bf..484ee5f9636b 100644
--- a/pkgs/tools/package-management/protontricks/default.nix
+++ b/pkgs/tools/package-management/protontricks/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonApplication rec {
   pname = "protontricks";
-  version = "1.12.1";
+  version = "1.13.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Matoking";
     repo = "protontricks";
     tag = version;
-    hash = "sha256-xNy7quksnZ6BnZk5Rz9kwwoC4xitmfnSe5Zj6gZO8S4=";
+    hash = "sha256-6z6J31EBXf0FU3fWjjg3dX7OAOiN9Z3ONdKIweJiZBY=";
   };
 
   patches = [
