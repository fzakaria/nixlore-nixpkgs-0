From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cwm: 7.4 -> 7.9
Date: Wed, 20 May 2026 00:57:43 +0000
Message-ID: <522110.patch.f71e27820598@nixpkgs.nixlore.dev>
In-Reply-To: <522110@nixpkgs.nixlore.dev>
References: <522110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522110/commits/f71e2782059888ea727957ee3caa589b0e81216e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwm/package.nix b/pkgs/by-name/cw/cwm/package.nix
index 588fe324b6fa..b64ede45cc8f 100644
--- a/pkgs/by-name/cw/cwm/package.nix
+++ b/pkgs/by-name/cw/cwm/package.nix
@@ -13,13 +13,13 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "cwm";
-  version = "7.4";
+  version = "7.9";
 
   src = fetchFromGitHub {
     owner = "leahneukirchen";
     repo = "cwm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L3u4mH2UH2pTHhSPVr5dUi94b9DheslkIWL6EgQ05yA=";
+    hash = "sha256-YC+x4YSPAgZ47PFMbzICv9ixfDxA1PG3ncLiMahSoUc=";
   };
 
   strictDeps = true;
