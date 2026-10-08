From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccls: 0.20250815.1 -> 0.20261004
Date: Thu, 08 Oct 2026 06:52:14 +0000
Message-ID: <571624.patch.017335cb40ea@nixpkgs.nixlore.dev>
In-Reply-To: <571624@nixpkgs.nixlore.dev>
References: <571624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571624/commits/017335cb40eafb1a88f4ce6a3c8df9c9c19a0b89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cc/ccls/package.nix b/pkgs/by-name/cc/ccls/package.nix
index 789bb27e164d..45ba3d41422d 100644
--- a/pkgs/by-name/cc/ccls/package.nix
+++ b/pkgs/by-name/cc/ccls/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccls";
-  version = "0.20250815.1";
+  version = "0.20261004";
 
   src = fetchFromGitHub {
     owner = "MaskRay";
     repo = "ccls";
     tag = finalAttrs.version;
-    hash = "sha256-3Wi8hsjFtFa0/HCZtli2omOskIlxV7FndbJv9MOWhMo=";
+    hash = "sha256-s/YcULWsyWZ/+iQWplJRuakvF2h0BNK01KQ+YfRuJ0A=";
   };
 
   strictDeps = true;
