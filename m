From: "kpcyrd" <git@rxv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] repro-env: adopt by kpcyrd
Date: Mon, 27 Apr 2026 23:23:05 +0000
Message-ID: <514247.patch.8c97faea7f14@nixpkgs.nixlore.dev>
In-Reply-To: <514247@nixpkgs.nixlore.dev>
References: <514247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514247/commits/8c97faea7f14e3a73427ff77a51f52e5078b1b56
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repro-env/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/repro-env/package.nix b/pkgs/by-name/re/repro-env/package.nix
index 7780dcabfd1a..6e8a5d32b32a 100644
--- a/pkgs/by-name/re/repro-env/package.nix
+++ b/pkgs/by-name/re/repro-env/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kpcyrd ];
     mainProgram = "repro-env";
   };
 })
