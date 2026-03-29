From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-03-19 -> 0-unstable-2026-03-28
Date: Sun, 29 Mar 2026 00:18:19 +0000
Message-ID: <504546.patch.6627a8eae724@nixpkgs.nixlore.dev>
In-Reply-To: <504546@nixpkgs.nixlore.dev>
References: <504546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504546/commits/6627a8eae724769b41a37c17cbae11b4d571dbb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index b1d8ff06d493..e4affdb8428f 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-03-19";
+  version = "0-unstable-2026-03-28";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "5e3e2918bf6f6ce1484f7f36b8f3ff6eee7e90d9";
-    hash = "sha256-TQjWBeVCC3fq+MGb0cC9ytbdXqJw2sOzzTcBEIxzP/M=";
+    rev = "5f4ee1f9772ee76fce5746ac180a11ceec207d9e";
+    hash = "sha256-CnzgL5VQacPNGEvbaFpvIA3SOLZRugFWRH2g+tTBboY=";
     fetchSubmodules = true;
   };
 
