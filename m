From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fork-cleaner: 2.3.1 -> 2.4.0
Date: Sat, 28 Mar 2026 08:10:46 +0000
Message-ID: <504317.patch.bf5584670856@nixpkgs.nixlore.dev>
In-Reply-To: <504317@nixpkgs.nixlore.dev>
References: <504317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504317/commits/bf5584670856d71f03b4a2e3c29d2194d5280615
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fork-cleaner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fork-cleaner/package.nix b/pkgs/by-name/fo/fork-cleaner/package.nix
index 9df74093631d..201f00d92e2d 100644
--- a/pkgs/by-name/fo/fork-cleaner/package.nix
+++ b/pkgs/by-name/fo/fork-cleaner/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "2.3.1";
+  version = "2.4.0";
 in
 buildGoModule {
   pname = "fork-cleaner";
@@ -14,10 +14,10 @@ buildGoModule {
     owner = "caarlos0";
     repo = "fork-cleaner";
     rev = "v${version}";
-    hash = "sha256-JNmpcDwmxR+s4regOWz8FAJllBNRfOCmVwkDs7tlChA=";
+    hash = "sha256-Io/IOJYa9qDCTTf6vQvZeco1iEDV7crnvzR539QDz40=";
   };
 
-  vendorHash = "sha256-QuIaXXkch5PCpX8P755X8j7MeNnbewWo7NB+Vue1/Pk=";
+  vendorHash = "sha256-+OlrXYjBiXtbMf/IRzj06J1yq2XdlQk54lnJtCmqymw=";
 
   # allowGoReference adds the flag `-trimpath` which is also denoted by, fork-cleaner goreleaser config
   #  <https://github.com/caarlos0/fork-cleaner/blob/645345bf97d751614270de4ade698ddbc53509c1/goreleaser.yml#L38>
