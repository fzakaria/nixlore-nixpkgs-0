From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-meet: 1.15.0 -> 1.16.0
Date: Fri, 15 May 2026 08:56:56 +0000
Message-ID: <520366.patch.630dda64c283@nixpkgs.nixlore.dev>
In-Reply-To: <520366@nixpkgs.nixlore.dev>
References: <520366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520366/commits/630dda64c283647225debfb05e184f97a438478d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-meet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index ee936d36244a..27e33e0b6561 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -7,13 +7,13 @@
   stdenv,
 }:
 let
-  version = "1.15.0";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-18DcrrEvqWR6caEVZYxQlSnKcxItEpNE+bMhtS4Aa0M=";
+    hash = "sha256-Oy3xwsJMMyAqFsvmt1uk3c7VHQBvsofl6OQ2/TBsf24=";
   };
 
   meta = {
