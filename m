From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: 1.6.0-unstable-2026-11-29 -> 2.0.0-unstable-2026-12-10
Date: Thu, 10 Dec 2026 05:31:01 +0000
Message-ID: <600171.patch.a5d53b592494@nixpkgs.nixlore.dev>
In-Reply-To: <600171@nixpkgs.nixlore.dev>
References: <600171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600171/commits/a5d53b5924944d2f7618e1b03d5eb9d890a4a59f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freediameter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index 73a853aeb42a..7f2539d87703 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "freediameter";
-  version = "1.6.0-unstable-2026-11-29";
+  version = "2.0.0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "freeDiameter";
     repo = "freeDiameter";
-    rev = "04cb69730fce0d9a58956ee798543a8127287e71";
-    hash = "sha256-PQLGJbSKX+1pdPsPIg+Dp5pMgBs62A0jeUB7zvYguiw=";
+    rev = "4fe9c92ca2eb66f9a0bbd9e33717a227e859175a";
+    hash = "sha256-fV47MJZ/VPdPc6JF9A011eTrzP7gRPut5J2wH7aNTyI=";
   };
 
   strictDeps = true;
