From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: 0-unstable-2025-06-05 -> 0-unstable-2025-08-18
Date: Fri, 01 Aug 2025 06:11:19 +0000
Message-ID: <430037.patch.bd2b14169af0@nixpkgs.nixlore.dev>
In-Reply-To: <430037@nixpkgs.nixlore.dev>
References: <430037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430037/commits/bd2b14169af046ab7f0344d6c925023515fbd062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index 3e7cc1c10415..db577be5722f 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "ols";
-  version = "0-unstable-2025-06-05";
+  version = "0-unstable-2025-08-18";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
-    rev = "c2a2283bf4e0cc2c2b25a6ee2014a18c3b11f3c7";
-    hash = "sha256-1okhaQ8L60FUIDfFsQtlcWyRlVStaOMDAscw3YiZCYo=";
+    rev = "2ba84dcc4e19a1b66e3c270b7391cc8ae92e97b4";
+    hash = "sha256-cA9JwZxV5lzwo0Ej+lbXnVphk1NrEscyi8LX0awJj1A=";
   };
 
   postPatch = ''
