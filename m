From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inflate64: 1.0.2 -> 1.0.0
Date: Tue, 14 Oct 2025 01:18:25 +0000
Message-ID: <451835.patch.fb27642ca296@nixpkgs.nixlore.dev>
In-Reply-To: <451835@nixpkgs.nixlore.dev>
References: <451835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451835/commits/fb27642ca29667f0c141535ad1cec53e3d8ffcbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inflate64/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index e844b2367110..63519356f378 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "inflate64";
-  version = "1.0.2";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "miurahr";
     repo = "inflate64";
     tag = "v${version}";
-    hash = "sha256-qYTkL37IzvrhYYwj6i6X8WRSQxprNKgBnQEYRnztzjA=";
+    hash = "sha256-Ytz+QbztpNm7cbUqWu0rlYzk3Q3qyg0evikCV22+mXo=";
   };
 
   build-system = [
