From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: 2.3.2 -> 2.3.5
Date: Fri, 06 Nov 2026 09:54:22 +0000
Message-ID: <583953.patch.3b0b29e99d5a@nixpkgs.nixlore.dev>
In-Reply-To: <583953@nixpkgs.nixlore.dev>
References: <583953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583953/commits/3b0b29e99d5a7a2b69396db7f66846cc86ba1d44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index cd38f7a95134..0b1089339984 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phpstan";
-  version = "2.3.2";
+  version = "2.3.5";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan";
     tag = finalAttrs.version;
-    hash = "sha256-ZSUfAAGzaLAzdXbWwid+ck8BPIiiPQNl+l0KGaUREII=";
+    hash = "sha256-dNP2jqiY9JD2+foto61gTim8bmjqa5ab0GPxbBOgMys=";
   };
 
   nativeBuildInputs = [
