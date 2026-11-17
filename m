From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlequalizer: 1.4.1 -> 1.4.2
Date: Tue, 17 Nov 2026 16:12:23 +0000
Message-ID: <589569.patch.54eedbdacf7d@nixpkgs.nixlore.dev>
In-Reply-To: <589569@nixpkgs.nixlore.dev>
References: <589569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589569/commits/54eedbdacf7d4f97c111d72b3b8b877038a8aea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlequalizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
index c8e5415abd0a..e28e752b3a8c 100644
--- a/pkgs/by-name/zl/zlequalizer/package.nix
+++ b/pkgs/by-name/zl/zlequalizer/package.nix
@@ -39,7 +39,7 @@ assert lib.assertOneOf "simdTarget" simdTarget [
 ];
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "zlequalizer";
-  version = "1.4.1";
+  version = "1.4.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,7 +48,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "ZL-Audio";
     repo = "ZLEqualizer";
     tag = finalAttrs.version;
-    hash = "sha256-odAT/EFwS+N9FBIew9AbDO4hJGQN2t3P2DPp7d+nflE=";
+    hash = "sha256-2bthcY/nK3Noxm0TiZJgb6cUbcN9tDPDRz8M2afxVBA=";
     fetchSubmodules = true;
   };
 
