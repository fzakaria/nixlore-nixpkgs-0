From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rage: add anish as maintainer
Date: Sat, 05 Dec 2026 14:35:19 +0000
Message-ID: <597950.patch.678ff2615ccc@nixpkgs.nixlore.dev>
In-Reply-To: <597950@nixpkgs.nixlore.dev>
References: <597950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597950/commits/678ff2615ccc0895b07f6a234fe76f389ac93914
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit d307c6b02f655aa5fc510198d0b8a55b5a7c8b63)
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
