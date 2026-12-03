From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/33] rosa-backdoor-detector: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:42 +0000
Message-ID: <597230.patch.d024064324d7@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/d024064324d7137f20c733f7843fe187d20ad8f5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosa-backdoor-detector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rosa-backdoor-detector/package.nix b/pkgs/by-name/ro/rosa-backdoor-detector/package.nix
index 9df4928bc316..3677521fdf97 100644
--- a/pkgs/by-name/ro/rosa-backdoor-detector/package.nix
+++ b/pkgs/by-name/ro/rosa-backdoor-detector/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/binsec/rosa";
     changelog = "https://github.com/binsec/rosa/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "rosa";
   };
 })
