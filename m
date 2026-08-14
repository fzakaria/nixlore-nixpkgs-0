From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ammonite: name the scala version in the description
Date: Fri, 14 Aug 2026 21:04:42 +0000
Message-ID: <552781.patch.9081ee558494@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/9081ee558494230b1535bb216c94a894cf890c6b
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three variants build a derivation called ammonite-3.0.9, so the
description is what tells them apart in nix search and nix profile list.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 7452fe23d861..b682fcb2044c 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -195,7 +195,7 @@ let
       '';
 
       meta = {
-        description = "Improved Scala REPL";
+        description = "Improved Scala REPL, built for Scala ${scalaVersion}";
         longDescription = ''
           The Ammonite-REPL is an improved Scala REPL, re-implemented from first principles.
           It is much more featureful than the default REPL and comes
