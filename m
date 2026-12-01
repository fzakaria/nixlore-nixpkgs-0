From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rage: add anish as maintainer
Date: Tue, 01 Dec 2026 19:50:42 +0000
Message-ID: <596232.patch.d307c6b02f65@nixpkgs.nixlore.dev>
In-Reply-To: <596232@nixpkgs.nixlore.dev>
References: <596232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596232/commits/d307c6b02f655aa5fc510198d0b8a55b5a7c8b63
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ra/rage/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
index 949282a20742..44efa614088f 100644
--- a/pkgs/by-name/ra/rage/package.nix
+++ b/pkgs/by-name/ra/rage/package.nix
@@ -55,7 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         asl20
         mit
       ];
-    maintainers = with lib.maintainers; [ ryantm ];
+    maintainers = with lib.maintainers; [
+      ryantm
+      anish
+    ];
     mainProgram = "rage";
   };
 })
