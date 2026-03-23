From: "Paul J" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hayagriva: add trespaul as maintainer
Date: Mon, 23 Mar 2026 09:56:06 +0000
Message-ID: <502492.patch.b91eaf9dbacf@nixpkgs.nixlore.dev>
In-Reply-To: <502492@nixpkgs.nixlore.dev>
References: <502492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502492/commits/b91eaf9dbacf2a28f1f5c7c28e1c6be2b5ad0a51
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayagriva/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hayagriva/package.nix b/pkgs/by-name/ha/hayagriva/package.nix
index 54ce9213f6a5..eab9cff39089 100644
--- a/pkgs/by-name/ha/hayagriva/package.nix
+++ b/pkgs/by-name/ha/hayagriva/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ trespaul ];
     mainProgram = "hayagriva";
   };
 })
