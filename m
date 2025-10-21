From: "Niyor Borah" <niyorborah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valent: 1.0.0.alpha.46-unstable-2024-10-26 -> 1.0.0.alpha.48
Date: Tue, 21 Oct 2025 16:55:01 +0000
Message-ID: <454263.patch.c4cee44a7ef2@nixpkgs.nixlore.dev>
In-Reply-To: <454263@nixpkgs.nixlore.dev>
References: <454263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454263/commits/c4cee44a7ef21e5265bdbd7175583f2abea1f7fb
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index 951ebb5a6069..dab44c4fb7de 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valent";
-  version = "1.0.0.alpha.46-unstable-2024-10-26";
+  version = "1.0.0.alpha.48";
 
   src = fetchFromGitHub {
     owner = "andyholmes";
     repo = "valent";
-    rev = "165a2791d4bf3e7dee69e3dd7885dbe4948265b9";
-    hash = "sha256-7klvOvwyAg+Xno6zWo8UByjaS9OkOuCceuZcAIEgdyU=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-CB3Jb7N8vcNTLCWXKoDh/wQkPW1CH6WRlwXg4efU3GY=";
     fetchSubmodules = true;
   };
 
