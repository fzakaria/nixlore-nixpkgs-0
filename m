From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z-lua: 1.8.26 -> 1.8.27
Date: Thu, 29 Oct 2026 04:46:36 +0000
Message-ID: <580383.patch.7c3507d72574@nixpkgs.nixlore.dev>
In-Reply-To: <580383@nixpkgs.nixlore.dev>
References: <580383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580383/commits/7c3507d72574be614aea4f14584e0b2b817bc71c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z-/z-lua/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/z-/z-lua/package.nix b/pkgs/by-name/z-/z-lua/package.nix
index 4d3174b2cb41..af2518d0908f 100644
--- a/pkgs/by-name/z-/z-lua/package.nix
+++ b/pkgs/by-name/z-/z-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z-lua";
-  version = "1.8.26";
+  version = "1.8.27";
 
   src = fetchFromGitHub {
     owner = "skywind3000";
     repo = "z.lua";
     tag = finalAttrs.version;
-    hash = "sha256-ohcBKf/m8vnypXVFm+09YbwAgA6BQkPB/Objnt/tZpw=";
+    hash = "sha256-ix5SsU4Tn8A60WSgv99mbCz1Xon5ogFaqdHwaEVlHwc=";
   };
 
   dontBuild = true;
