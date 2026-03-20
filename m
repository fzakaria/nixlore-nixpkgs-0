From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] itgmania: add myself as maintainer
Date: Fri, 20 Mar 2026 11:08:07 +0000
Message-ID: <501591.patch.dc4b9cacfc86@nixpkgs.nixlore.dev>
In-Reply-To: <501591@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591/commits/dc4b9cacfc86cade7c89904ed266d342ea6214a4
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I play this game as well and would like to adopt maintainership.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/it/itgmania/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/it/itgmania/package.nix b/pkgs/by-name/it/itgmania/package.nix
index f17bc900481b..ed3eb8f1d7b5 100644
--- a/pkgs/by-name/it/itgmania/package.nix
+++ b/pkgs/by-name/it/itgmania/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ftsimas
       maxwell-lt
+      ungeskriptet
     ];
     mainProgram = "itgmania";
   };
