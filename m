From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python314Packages.sharedmem: update license
Date: Thu, 02 Jul 2026 07:20:56 +0000
Message-ID: <537709.patch.b5dfc33f8168@nixpkgs.nixlore.dev>
In-Reply-To: <537709@nixpkgs.nixlore.dev>
References: <537709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537709/commits/b5dfc33f8168726a2823b7ca9c06b60f8404a862
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sharedmem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sharedmem/default.nix b/pkgs/development/python-modules/sharedmem/default.nix
index 527fe8947c00..bb32022ec263 100644
--- a/pkgs/development/python-modules/sharedmem/default.nix
+++ b/pkgs/development/python-modules/sharedmem/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "http://rainwoodman.github.io/sharedmem/";
     description = "Easier parallel programming on shared memory computers";
     maintainers = with lib.maintainers; [ edwtjo ];
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
   };
 })
