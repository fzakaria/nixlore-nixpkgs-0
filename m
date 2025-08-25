From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inflate64: 1.0.1 -> 1.0.0
Date: Mon, 25 Aug 2025 16:14:21 +0000
Message-ID: <436811.patch.1618074c930e@nixpkgs.nixlore.dev>
In-Reply-To: <436811@nixpkgs.nixlore.dev>
References: <436811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436811/commits/1618074c930e812759e1c791901790d88805ef2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inflate64/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index 35da809726c4..8f65f0c964b8 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "inflate64";
-  version = "1.0.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "miurahr";
     repo = "inflate64";
     tag = "v${version}";
-    hash = "sha256-deFx8NMbGLP51CdNvmZ25LQ5FLPBb1PB3QhGhIfTMfc=";
+    hash = "sha256-Ytz+QbztpNm7cbUqWu0rlYzk3Q3qyg0evikCV22+mXo=";
   };
 
   build-system = [
