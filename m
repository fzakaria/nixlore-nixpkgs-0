From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resonarium: 0.0.11 -> 1.0.0
Date: Sun, 17 May 2026 01:02:40 +0000
Message-ID: <521139.patch.4fe4e2b21b07@nixpkgs.nixlore.dev>
In-Reply-To: <521139@nixpkgs.nixlore.dev>
References: <521139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521139/commits/4fe4e2b21b071b95a2170c4698558d02b10ca8e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resonarium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resonarium/package.nix b/pkgs/by-name/re/resonarium/package.nix
index 26f52c5ef11e..3eee9c758d70 100644
--- a/pkgs/by-name/re/resonarium/package.nix
+++ b/pkgs/by-name/re/resonarium/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "resonarium";
-  version = "0.0.11";
+  version = "1.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "resonarium";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-/ezkq1er/OteoLrqXe60/QmC5BOqoRcoGvtr93wBioE=";
+    hash = "sha256-5tSCTgeo2vSNPosgsR3irX3Xud0ySA+MUotQNa1K/xo=";
   };
 
   strictDeps = true;
