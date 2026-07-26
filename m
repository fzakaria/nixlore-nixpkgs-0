From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2026-07-16 -> 1.8.1-unstable-2026-07-19
Date: Sun, 26 Jul 2026 13:54:28 +0000
Message-ID: <545954.patch.8f0cfdba2bd6@nixpkgs.nixlore.dev>
In-Reply-To: <545954@nixpkgs.nixlore.dev>
References: <545954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545954/commits/8f0cfdba2bd62e13772bd219360830e559ebf53a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index e4b74e0b8e17..17b7a2d54c86 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2026-07-16";
+    version = "1.8.1-unstable-2026-07-19";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "078b2e8484be379d4e1eab139c6fd57c188c1754";
-      hash = "sha256-Wje8GsdMcUptQEVsG7Ww8nW3PUuk/Y67zsjf+KjPPB8=";
+      rev = "e8ab49a5e4d3edd49cfa9b7b9d65334693d2da5d";
+      hash = "sha256-+HYcfdMTDAzm5quT67YhsH4TuUcsHSRBPiucCk+qgDw=";
     };
 
     dontVersionCheck = true;
