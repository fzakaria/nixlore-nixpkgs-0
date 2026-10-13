From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loqedapi: 2.1.17 -> 2.1.18
Date: Tue, 13 Oct 2026 15:05:16 +0000
Message-ID: <573626.patch.43d1a757283b@nixpkgs.nixlore.dev>
In-Reply-To: <573626@nixpkgs.nixlore.dev>
References: <573626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573626/commits/43d1a757283b133030a50100da6586aea3f165de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loqedapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loqedapi/default.nix b/pkgs/development/python-modules/loqedapi/default.nix
index 28c34f51e17a..bf6e24d6f0c9 100644
--- a/pkgs/development/python-modules/loqedapi/default.nix
+++ b/pkgs/development/python-modules/loqedapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "loqedapi";
-  version = "2.1.17";
+  version = "2.1.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cpolhout";
     repo = "loqedAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0gYPo6uYR6FZk2bV01PcoiWitGiWU0sGQTr+qjYO7U4=";
+    hash = "sha256-9IYVFa2yQshDhc2vGJs3ZfF4Ju6wlkif0UivWFl8jCw=";
   };
 
   build-system = [
