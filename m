From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.packages.linux_6_18.evdi: 1.14.11 -> 1.14.11-unstable-2025-12-18
Date: Thu, 18 Dec 2025 10:29:29 +0000
Message-ID: <471960.patch.5d5c86782491@nixpkgs.nixlore.dev>
In-Reply-To: <471960@nixpkgs.nixlore.dev>
References: <471960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471960/commits/5d5c867824917715a3d64a3db58dac1920ac7d5a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With kernel >= 6.18 support
---
 pkgs/os-specific/linux/evdi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index 0782834818e4..c74c88959cc5 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "evdi";
-  version = "1.14.11";
+  version = "1.14.11-unstable-2025-12-18";
 
   src = fetchFromGitHub {
     owner = "DisplayLink";
     repo = "evdi";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SxYUhu76vwgCQgjOYVpvdWsFpNcyzuSjZe3x/v566VU=";
+    rev = "5d708d117baab842d6960f0ec61808a1541bda57";
+    hash = "sha256-XDikW7abWu8QYqJ35KEwILCE9Z7Fyi9PRNbcYb+FW/4=";
   };
 
   prePatch = ''
