From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: 1.6.0-unstable-2026-11-18 -> 1.6.0-unstable-2026-11-29
Date: Mon, 30 Nov 2026 10:03:22 +0000
Message-ID: <595492.patch.fd3e7cd4e84b@nixpkgs.nixlore.dev>
In-Reply-To: <595492@nixpkgs.nixlore.dev>
References: <595492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595492/commits/fd3e7cd4e84b068193efbae36cee7af6e8b3b7c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25122390ddd4484ff3bfe3f5727100a7eee48e37)
---
 pkgs/by-name/fr/freediameter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index 1325b8397fac..73a853aeb42a 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "freediameter";
-  version = "1.6.0-unstable-2026-11-18";
+  version = "1.6.0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "freeDiameter";
     repo = "freeDiameter";
-    rev = "19e148d13b621cd33e0184ab14430f052c749817";
-    hash = "sha256-ewaKzLioVxp358aGiG6zAPSij1C28fvBZWHdQYzmMRo=";
+    rev = "04cb69730fce0d9a58956ee798543a8127287e71";
+    hash = "sha256-PQLGJbSKX+1pdPsPIg+Dp5pMgBs62A0jeUB7zvYguiw=";
   };
 
   strictDeps = true;
