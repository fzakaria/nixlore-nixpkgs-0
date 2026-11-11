From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: correct meta.mainDarwinApp
Date: Wed, 11 Nov 2026 05:40:53 +0000
Message-ID: <586566.patch.809e424dbbe3@nixpkgs.nixlore.dev>
In-Reply-To: <586566@nixpkgs.nixlore.dev>
References: <586566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586566/commits/809e424dbbe3e07130c5be34b8dfa0a0c2e49d03
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 0ee4a3227003..6d89cbd8016e 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -295,7 +295,7 @@ clangStdenv.mkDerivation (finalAttrs: {
       tmarkus
       fliegendewurst
     ];
-    mainDarwinApp = "mainDarwinApp.app";
+    mainDarwinApp = "PrusaSlicer.app";
     platforms = lib.platforms.unix;
   };
 })
