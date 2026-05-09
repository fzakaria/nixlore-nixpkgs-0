From: "Kauan Decarli" <kauandecarli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thcrap-steam-proton-wrapper: 0-unstable-2024-04-03 -> 0-unstable-2026-02-11
Date: Sat, 09 May 2026 19:02:47 +0000
Message-ID: <518476.patch.dea75373f2eb@nixpkgs.nixlore.dev>
In-Reply-To: <518476@nixpkgs.nixlore.dev>
References: <518476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518476/commits/dea75373f2eb9f7b4dfc0e9ba8eea6416530a8f3
X-GitHub-Login: nerusuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
index b4df96df288e..a287499f670b 100644
--- a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
+++ b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "thcrap-proton";
-  version = "0-unstable-2024-04-03";
+  version = "0-unstable-2026-02-11";
 
   src = fetchFromGitHub {
     owner = "nerusuki";
     repo = "thcrap-steam-proton-wrapper";
-    rev = "2b636c3f5f1ce1b9b41f731aa9397aa68d2ce66b";
-    hash = "sha256-J2O8F75NMdsxSaNVr8zLf+vLEJE6CHqWQIIscuuJZ3o=";
+    rev = "a5edfe44ead2df2e6bca54bd738ae0dc3284e679";
+    hash = "sha256-4RTVfcwlYW+KPyPIon0X1d4SPsF6cFkRSXBfe4yzAyQ=";
   };
 
   buildInputs = [ subversion ];
