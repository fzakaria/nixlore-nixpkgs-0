From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opn2bankeditor: 1.3-unstable-2026-05-05 -> 1.3-unstable-2026-07-24
Date: Sat, 25 Jul 2026 19:17:05 +0000
Message-ID: <545716.patch.742a14957d35@nixpkgs.nixlore.dev>
In-Reply-To: <545716@nixpkgs.nixlore.dev>
References: <545716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545716/commits/742a14957d35ad0026fab4e749be1a86f757512e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opn2bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index cb3872eb9850..cd40162cad7e 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opn2bankeditor";
-  version = "1.3-unstable-2026-05-05";
+  version = "1.3-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opn2bankeditor";
-    rev = "c3e12e6b1fc1a6a295fe66c64eceeba5e52832f2";
+    rev = "4274c035c2b070c0c52da12dfe9cf241ac00aa4d";
     fetchSubmodules = true;
-    hash = "sha256-NosvIFVqu2b0p6QAzd+r5+TcxTNB66PZS358pWB8xpk=";
+    hash = "sha256-Or4iLI+JTyw0xbVla5uTbqhnU6PZuCaApYWma4pzBJQ=";
   };
 
   nativeBuildInputs = [
