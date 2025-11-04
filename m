From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tsx: add HigherOrderLogic as maintainer
Date: Tue, 04 Nov 2025 13:37:46 +0000
Message-ID: <458471.patch.8db56aee4d05@nixpkgs.nixlore.dev>
In-Reply-To: <458471@nixpkgs.nixlore.dev>
References: <458471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458471/commits/8db56aee4d058df2fd6b9f0146d319d070074743
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index 360d7847d6cd..80cef1ec8c63 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -104,7 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "TypeScript Execute (tsx): The easiest way to run TypeScript in Node.js";
     homepage = "https://tsx.is";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sdedovic ];
+    maintainers = with lib.maintainers; [
+      sdedovic
+      higherorderlogic
+    ];
     mainProgram = "tsx";
   };
 })
