From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rgx: adopt
Date: Sat, 23 May 2026 14:49:56 +0000
Message-ID: <523388.patch.27e2d4439a92@nixpkgs.nixlore.dev>
In-Reply-To: <523388@nixpkgs.nixlore.dev>
References: <523388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523388/commits/27e2d4439a9290bef7552fa635c979377bbb8e2f
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index 9a58e8e77a26..905a7798c861 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -40,7 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20 # or
       mit
     ];
-    maintainers = with lib.maintainers; [ Cameo007 ];
+    maintainers = with lib.maintainers; [
+      Cameo007
+      kybe236
+    ];
     mainProgram = "rgx";
   };
 })
