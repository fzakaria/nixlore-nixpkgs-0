From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.selectolax: 0.4.12 -> 0.4.13
Date: Sat, 03 Oct 2026 15:04:59 +0000
Message-ID: <569866.patch.98073b36d5bb@nixpkgs.nixlore.dev>
In-Reply-To: <569866@nixpkgs.nixlore.dev>
References: <569866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569866/commits/98073b36d5bb73df3af318ed1e731b322a56ab21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/selectolax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
index cdce3effe69a..4aa388ed83ad 100644
--- a/pkgs/development/python-modules/selectolax/default.nix
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "selectolax";
-  version = "0.4.12";
+  version = "0.4.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
     repo = "selectolax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t3kw1KM+wFZU0BNhEcCgnv/J6S2erXGKYd68bV1/uew=";
+    hash = "sha256-xbhSmAAlWpT5COGsBx+cYCURn0/pyYeiI5qWPBFRNkc=";
   };
 
   patches = [
