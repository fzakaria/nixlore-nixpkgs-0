From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] radicle-tui: add radicle team as maintainer
Date: Mon, 30 Mar 2026 18:07:14 +0000
Message-ID: <505062.patch.c8b13f6418ca@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/c8b13f6418ca9abe97a5a8799e5fd5c5b93d5da8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b3d212d4a8b8ee2bc4c8b65b61e7054a9bd61f9)
---
 pkgs/by-name/ra/radicle-tui/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
index ac536ae1bc59..1e2d3564d3e1 100644
--- a/pkgs/by-name/ra/radicle-tui/package.nix
+++ b/pkgs/by-name/ra/radicle-tui/package.nix
@@ -72,10 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20 # or
       mit
     ];
-    maintainers = with lib.maintainers; [
-      matthiasbeyer
-      defelo
-    ];
+    teams = [ lib.teams.radicle ];
     mainProgram = "rad-tui";
   };
 })
