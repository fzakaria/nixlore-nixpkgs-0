From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.4-unstable-2025-11-14 -> 1.9.4-unstable-2026-01-22
Date: Mon, 26 Jan 2026 14:20:05 +0000
Message-ID: <484033.patch.3767c7da57e0@nixpkgs.nixlore.dev>
In-Reply-To: <484033@nixpkgs.nixlore.dev>
References: <484033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484033/commits/3767c7da57e0663b07ae88018449d03f14c146d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 8beaf1154d5c..014f25c05b60 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.4-unstable-2025-11-14";
+  version = "1.9.4-unstable-2026-01-22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "08913377c968d39f11fa2d546aa8d53a99bb5e98";
-    hash = "sha256-vn1rAOFB2vq04Y/WAE44iH/b/zamAmvq8putUKwNqR8=";
+    rev = "46c4fde3831dcf00ed85ee4e089df28601932229";
+    hash = "sha256-9/9TSLXcFC+ItCCCQGaYoCjOyPH9Zx3JCKJJXf0SINI=";
   };
 
   build-system = with python3Packages; [
