From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.py-sr25519-bindings: update src repo and homepage
Date: Fri, 06 Mar 2026 22:02:45 +0000
Message-ID: <497374.patch.76e50405a842@nixpkgs.nixlore.dev>
In-Reply-To: <497374@nixpkgs.nixlore.dev>
References: <497374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497374/commits/76e50405a8423db2cf2624de8460efee3bb1f9c1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-sr25519-bindings/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
index 8aa65b268b23..f88d6909b8f4 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/default.nix
+++ b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
@@ -15,8 +15,8 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "polkascan";
-    repo = "py-sr25519-bindings";
+    owner = "JAMdotTech";
+    repo = "py-sr25519";
     tag = "v${version}";
     hash = "sha256-lia0hA3EayeJN4hf1dE5ezuitknIIQirnWwVjGtdMoo=";
   };
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python bindings for sr25519 library";
-    homepage = "https://github.com/polkascan/py-sr25519-bindings";
+    homepage = "https://github.com/JAMdotTech/py-sr25519";
     changelog = "https://github.com/JAMdotTech/py-sr25519/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
