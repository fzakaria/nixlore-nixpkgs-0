From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mayim: 1.3.2 -> 1.4.2
Date: Sun, 04 Oct 2026 01:40:27 +0000
Message-ID: <570019.patch.e23a4634429a@nixpkgs.nixlore.dev>
In-Reply-To: <570019@nixpkgs.nixlore.dev>
References: <570019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570019/commits/e23a4634429acde8400187d402ab03e355da8304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
index 8fdcee438141..b0c5c052eb34 100644
--- a/pkgs/development/python-modules/mayim/default.nix
+++ b/pkgs/development/python-modules/mayim/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "mayim";
-  version = "1.3.2";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ahopkins";
     repo = "mayim";
     tag = "v${version}";
-    hash = "sha256-HEnzHpgTbEZOBzUG7DDIO9YRWIoLroLY+Spq/jkMib0=";
+    hash = "sha256-QoX3btxsnlymmDuCmZxmtYrgt48RfGqA2YgXo0ymOMc=";
   };
 
   build-system = [
