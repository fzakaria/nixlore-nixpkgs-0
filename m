From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frozen-containers: 1.2.0-unstable-2026-04-20 -> 1.2.0-unstable-2026-09-23
Date: Tue, 29 Sep 2026 06:20:46 +0000
Message-ID: <568154.patch.5612947835e5@nixpkgs.nixlore.dev>
In-Reply-To: <568154@nixpkgs.nixlore.dev>
References: <568154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568154/commits/5612947835e58a76300f4fc5293ffa9439d4bb64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frozen-containers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frozen-containers/package.nix b/pkgs/by-name/fr/frozen-containers/package.nix
index 3ef8e7dca1d0..aee50d2c449f 100644
--- a/pkgs/by-name/fr/frozen-containers/package.nix
+++ b/pkgs/by-name/fr/frozen-containers/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "frozen-containers";
-  version = "1.2.0-unstable-2026-04-20";
+  version = "1.2.0-unstable-2026-09-23";
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "frozen";
-    rev = "b07a5c8187bc3e6f1461efab89fe07f467e300db";
-    hash = "sha256-eZdiLKUcx1MTcW+HyoRi6U/lUbs/qAQhRw0wX3tpUjY=";
+    rev = "1a6065fc39263b24e024317044d5833d690c474a";
+    hash = "sha256-H6kA+su5VHF3uvSG56Sj4LRWaOuvoA2e2XKuQKwly4Y=";
   };
 
   nativeBuildInputs = [ cmake ];
