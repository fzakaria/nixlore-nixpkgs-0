From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/85] nix: add mimalloc dep
Date: Sun, 24 May 2026 16:40:50 +0000
Message-ID: <523674.patch.eeeb96fdc94f@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/eeeb96fdc94f79a807452a893bd49897c3fbede5
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/modular/src/libmain/package.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/nix/modular/src/libmain/package.nix b/pkgs/tools/package-management/nix/modular/src/libmain/package.nix
index 08b6d4e1e400..90a210725c65 100644
--- a/pkgs/tools/package-management/nix/modular/src/libmain/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libmain/package.nix
@@ -7,6 +7,7 @@
   nix-util,
   nix-store,
   nix-expr,
+  mimalloc,
 
   # Configuration Options
 
@@ -27,6 +28,7 @@ mkMesonLibrary (finalAttrs: {
       nix-util
       nix-store
       openssl
+      mimalloc
     ];
 
   meta = {
