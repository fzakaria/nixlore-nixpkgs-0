From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-06-11 -> 0-unstable-2025-10-04
Date: Sun, 05 Oct 2025 03:41:00 +0000
Message-ID: <448727.patch.fad41d5a5dec@nixpkgs.nixlore.dev>
In-Reply-To: <448727@nixpkgs.nixlore.dev>
References: <448727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448727/commits/fad41d5a5decb133ed0625b597506a161d2cdcf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 4f94568f3568..7a9e430b4f51 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-06-11";
+  version = "0-unstable-2025-10-04";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "b51cfa38c41abe9933b40e1583807b105c5933c1";
-    hash = "sha256-EEML6agNDQbCZ1+b4dTHr3JA9Jh3iTW0U4krVylGVTg=";
+    rev = "dd5b73cd78d32618aca3f81a041e45c8d2adcece";
+    hash = "sha256-x8glXiweW1/mzPjGrGRDeCHIG1GqbjvEmAM4sEhor14=";
     fetchSubmodules = true;
   };
 
