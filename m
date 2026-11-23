From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cow: use `pname` instead of `name`
Date: Mon, 23 Nov 2026 10:03:17 +0000
Message-ID: <592050.patch.1312e593409e@nixpkgs.nixlore.dev>
In-Reply-To: <592050@nixpkgs.nixlore.dev>
References: <592050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592050/commits/1312e593409e1425c93f04a7c47b0c0829b2657f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cow/package.nix b/pkgs/by-name/co/cow/package.nix
index 582dd5c4072f..748d4deaa473 100644
--- a/pkgs/by-name/co/cow/package.nix
+++ b/pkgs/by-name/co/cow/package.nix
@@ -22,7 +22,7 @@
 
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "cow";
+  pname = "cow";
   version = "0.3";
 
   src = fetchFromCodeberg {
