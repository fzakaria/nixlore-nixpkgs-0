From: "ZachDavies" <zdmalta@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] LycheeSlicer: add ZachDavies as maintainer
Date: Sun, 10 Aug 2025 10:12:26 +0000
Message-ID: <432482.patch.c6bc3b967956@nixpkgs.nixlore.dev>
In-Reply-To: <432482@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482/commits/c6bc3b9679561a41bf00642b92d62a06aa61c3fb
X-GitHub-Login: ZachDavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/LycheeSlicer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
index 07137f72633a..54e5b60e0496 100644
--- a/pkgs/by-name/ly/LycheeSlicer/package.nix
+++ b/pkgs/by-name/ly/LycheeSlicer/package.nix
@@ -47,7 +47,10 @@ appimageTools.wrapType2 {
     description = "All-in-one 3D slicer for resin and FDM printers";
     homepage = "https://lychee.mango3d.io/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ tarinaky ];
+    maintainers = with lib.maintainers; [ 
+      tarinaky
+      ZachDavies
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "lychee";
   };
