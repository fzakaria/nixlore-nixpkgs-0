From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petsctools: 2026.0 -> 2026.1
Date: Fri, 02 Oct 2026 01:34:33 +0000
Message-ID: <569256.patch.429f3d2b8a8a@nixpkgs.nixlore.dev>
In-Reply-To: <569256@nixpkgs.nixlore.dev>
References: <569256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569256/commits/429f3d2b8a8a53c8accb14119d913e5aad3ab51b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petsctools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petsctools/default.nix b/pkgs/development/python-modules/petsctools/default.nix
index aa6fd9d2c689..c873fd59c73f 100644
--- a/pkgs/development/python-modules/petsctools/default.nix
+++ b/pkgs/development/python-modules/petsctools/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petsctools";
-  version = "2026.0";
+  version = "2026.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "petsctools";
     tag = finalAttrs.version;
-    hash = "sha256-IMDPjhyehOkyifSJ7nOJQbZu21w6Xyyz9fv/WLDpEgQ=";
+    hash = "sha256-XfovdSahXTPRk22w+falRg+7Z+3hqb3Hd8Jsx9zxf/I=";
   };
 
   build-system = [
