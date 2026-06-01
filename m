From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: enable on darwin
Date: Mon, 01 Jun 2026 23:25:42 +0000
Message-ID: <526926.patch.d1eb00665133@nixpkgs.nixlore.dev>
In-Reply-To: <526926@nixpkgs.nixlore.dev>
References: <526926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526926/commits/d1eb006651335e82e0f61609c93fe3eb35b4734b
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds just fine on darwin as is.
---
 pkgs/by-name/gi/git-graph/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index c73462bb1cbc..e582b795899f 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -22,7 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command line tool to show clear git graphs arranged for your branching model";
     homepage = "https://github.com/mlange-42/git-graph";
     license = lib.licenses.mit;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       cafkafk
       matthiasbeyer
