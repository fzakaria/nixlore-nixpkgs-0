From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d-seams: remove iedame from maintainers
Date: Tue, 17 Nov 2026 19:54:35 +0000
Message-ID: <589624.patch.6e4a966e696d@nixpkgs.nixlore.dev>
In-Reply-To: <589624@nixpkgs.nixlore.dev>
References: <589624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589624/commits/6e4a966e696d56aa71631455c96dc918b88645df
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/d-/d-seams/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/d-/d-seams/package.nix b/pkgs/by-name/d-/d-seams/package.nix
index 7144673c5862..b7331fb90c99 100644
--- a/pkgs/by-name/d-/d-seams/package.nix
+++ b/pkgs/by-name/d-/d-seams/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Deferred Structural Elucidation Analysis for Molecular Simulations";
     homepage = "https://dseams.info";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "seams";
   };
