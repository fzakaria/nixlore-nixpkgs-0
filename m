From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quake-shareware: set `pname`
Date: Mon, 23 Nov 2026 10:11:02 +0000
Message-ID: <592054.patch.38ecd4baad8f@nixpkgs.nixlore.dev>
In-Reply-To: <592054@nixpkgs.nixlore.dev>
References: <592054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592054/commits/38ecd4baad8f46bd071c1c8c7d736273fda09fe0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake-shareware/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quake-shareware/package.nix b/pkgs/by-name/qu/quake-shareware/package.nix
index 0c8f5a693b9f..737a75a168cb 100644
--- a/pkgs/by-name/qu/quake-shareware/package.nix
+++ b/pkgs/by-name/qu/quake-shareware/package.nix
@@ -7,6 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   name = "pak0.pak";
+  pname = "quake-shareware";
   version = "1.06";
 
   src = fetchurl {
