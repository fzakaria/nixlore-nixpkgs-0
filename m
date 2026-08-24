From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arandr: 0.1.11 -> debian/0.1.11-1
Date: Mon, 24 Aug 2026 10:27:15 +0000
Message-ID: <556035.patch.f4155bd5aeab@nixpkgs.nixlore.dev>
In-Reply-To: <556035@nixpkgs.nixlore.dev>
References: <556035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556035/commits/f4155bd5aeab2f45e4a9c6279a581d63f7d04839
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arandr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
index 62a8233f73dc..ff832f7c7352 100644
--- a/pkgs/by-name/ar/arandr/package.nix
+++ b/pkgs/by-name/ar/arandr/package.nix
@@ -21,14 +21,14 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "arandr";
-  version = "0.1.11";
+  version = "debian/0.1.11-1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "arandr";
     repo = "arandr";
     tag = finalAttrs.version;
-    hash = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
+    hash = "sha256-KAnTo3+0WTB1SzMCM8vDMPJhPw/fsT4msRETXwE21qA=";
   };
 
   patches = [
