From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dippi: fix meta.mainProgram
Date: Sun, 07 Dec 2025 08:56:54 +0000
Message-ID: <468636.patch.21990ec3de23@nixpkgs.nixlore.dev>
In-Reply-To: <468636@nixpkgs.nixlore.dev>
References: <468636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468636/commits/21990ec3de234f90073655be5523c2594b4d2365
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dippi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dippi/package.nix b/pkgs/by-name/di/dippi/package.nix
index 0f6dc82d5ed1..079a34d1c51e 100644
--- a/pkgs/by-name/di/dippi/package.nix
+++ b/pkgs/by-name/di/dippi/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Calculate display info like DPI and aspect ratio";
     homepage = "https://github.com/cassidyjames/dippi";
-    mainProgram = "com.github.cassidyjames.dippi";
+    mainProgram = "com.cassidyjames.dippi";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ zendo ];
