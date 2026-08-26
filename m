From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl_wmbus: 1.1.0 -> d2be82c
Date: Wed, 26 Aug 2026 13:21:29 +0000
Message-ID: <556731.patch.4ad14660a028@nixpkgs.nixlore.dev>
In-Reply-To: <556731@nixpkgs.nixlore.dev>
References: <556731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556731/commits/4ad14660a02889b554cacc2ef24de6f5fa83fa6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_wmbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
index 0d49843d11bd..99e41aa51dae 100644
--- a/pkgs/by-name/rt/rtl_wmbus/package.nix
+++ b/pkgs/by-name/rt/rtl_wmbus/package.nix
@@ -11,12 +11,12 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rtl-wmbus";
-  version = "1.1.0";
+  version = "d2be82c";
   src = fetchFromGitHub {
     owner = "xaelsouth";
     repo = "rtl-wmbus";
     tag = "${finalAttrs.version}";
-    hash = "sha256-T8cYRkj7w4nAtcPvDkpPTwbDPXUr1qYZtyDtTjHWDMA=";
+    hash = "sha256-TbNOvEyG0vNG68UpKRwJYDcUiDWTujneSD0Vx/4eFrA=";
 
     # need to fetch revision from git
     leaveDotGit = true;
