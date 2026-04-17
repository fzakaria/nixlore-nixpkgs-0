From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2026-04-08 -> 0-unstable-2026-04-16
Date: Fri, 17 Apr 2026 09:12:31 +0000
Message-ID: <510830.patch.e5271885308b@nixpkgs.nixlore.dev>
In-Reply-To: <510830@nixpkgs.nixlore.dev>
References: <510830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510830/commits/e5271885308b42c0fac958c8767709aacc1d5a2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 510084be1b3f..ac12012274ec 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -15,13 +15,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2026-04-08";
+  version = "0-unstable-2026-04-16";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "2a5e1cf9fe2261f2ad56871a6d2ed12d6ac34083";
-    hash = "sha256-vG53leoltVF7jXnf7AJRUIkbytqsqheoKG7bt7oB/h4=";
+    rev = "83b8d2aa23b2d385087dabe5a5a8afd5e296013d";
+    hash = "sha256-d7Kld2ehO+EWkCl2/Pb+xP6p/RuEZFR24JItGDLpHJY=";
     fetchSubmodules = false;
   };
 
