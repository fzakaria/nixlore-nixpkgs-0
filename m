From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canfigger: update license
Date: Sat, 18 Apr 2026 00:52:39 +0000
Message-ID: <511051.patch.eed6d71f194a@nixpkgs.nixlore.dev>
In-Reply-To: <511051@nixpkgs.nixlore.dev>
References: <511051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511051/commits/eed6d71f194a1738fc145f1b651cbaa24023bdbd
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canfigger/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/canfigger/package.nix b/pkgs/by-name/ca/canfigger/package.nix
index d297e907d70f..f7f6ad629a23 100644
--- a/pkgs/by-name/ca/canfigger/package.nix
+++ b/pkgs/by-name/ca/canfigger/package.nix
@@ -22,16 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  # canfigger has asan and ubsan enabled by default, disable it here
-  mesonFlags = [
-    "-Dcanfigger:b_sanitize=none"
-  ];
-
   meta = {
     description = "Lightweight library designed to parse configuration files";
     homepage = "https://github.com/andy5995/canfigger";
     changelog = "https://github.com/andy5995/canfigger/blob/${finalAttrs.src.rev}/ChangeLog.txt";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iynaix ];
     mainProgram = "canfigger";
     platforms = lib.platforms.all;
