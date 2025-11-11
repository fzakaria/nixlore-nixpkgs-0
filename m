From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: 10.4.1 -> 10.5.0
Date: Tue, 11 Nov 2025 12:32:59 +0000
Message-ID: <460650.patch.aebd0aafd453@nixpkgs.nixlore.dev>
In-Reply-To: <460650@nixpkgs.nixlore.dev>
References: <460650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460650/commits/aebd0aafd4532c5855c47222e6693b97a09cd162
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/FRRouting/frr/releases/tag/frr-10.5.0

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/fr/frr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
index 8094336da5bb..92e8b29d992e 100644
--- a/pkgs/by-name/fr/frr/package.nix
+++ b/pkgs/by-name/fr/frr/package.nix
@@ -80,13 +80,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frr";
-  version = "10.4.1";
+  version = "10.5.0";
 
   src = fetchFromGitHub {
     owner = "FRRouting";
     repo = "frr";
     rev = "frr-${finalAttrs.version}";
-    hash = "sha256-pEnMOy1/gIs8a/XCGixF3ZkSwUZ1PPuaSFBminY86DA=";
+    hash = "sha256-kH17RL8Tz11d18d5Vvos8y1B+lZaHJZmIwJmnjHWAYg=";
   };
 
   # Without the std explicitly set, we may run into abseil-cpp
