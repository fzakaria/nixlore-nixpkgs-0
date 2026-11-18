From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: 1.6.0-unstable-2025-10-18 -> 1.6.0-unstable-2026-11-18
Date: Wed, 18 Nov 2026 22:02:34 +0000
Message-ID: <590098.patch.bef41d131490@nixpkgs.nixlore.dev>
In-Reply-To: <590098@nixpkgs.nixlore.dev>
References: <590098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590098/commits/bef41d13149037477986682fdd01df3d35b92f77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freediameter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index 2c6f7e16c770..1325b8397fac 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "freediameter";
-  version = "1.6.0-unstable-2025-10-18";
+  version = "1.6.0-unstable-2026-11-18";
 
   src = fetchFromGitHub {
     owner = "freeDiameter";
     repo = "freeDiameter";
-    rev = "9d4bc47584bfeced9de708fe00f5629ac4689db5";
-    hash = "sha256-NHOsmRfdBXN59lGZAlDzwEqEkekZaux3shaGhP87Rdc=";
+    rev = "19e148d13b621cd33e0184ab14430f052c749817";
+    hash = "sha256-ewaKzLioVxp358aGiG6zAPSij1C28fvBZWHdQYzmMRo=";
   };
 
   strictDeps = true;
