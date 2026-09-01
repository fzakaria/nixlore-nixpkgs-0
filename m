From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 2.42.1 -> 2.44.0
Date: Tue, 01 Sep 2026 17:47:56 +0000
Message-ID: <558866.patch.1815d19ca6a2@nixpkgs.nixlore.dev>
In-Reply-To: <558866@nixpkgs.nixlore.dev>
References: <558866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558866/commits/1815d19ca6a2a884f78c12daf3ac8df68a4222f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index f481529c4f01..c921f300bfc2 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "2.42.1";
+  version = "2.44.0";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OZmASDrnQxDnDDpensv+Ltgtc6IclLaZ5baZDy4kQxE=";
+    hash = "sha256-UsQDwoMmOSKqYxA7SDNIg44BakiAOyaa3CWMp3R0yng=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-1FItTPqrBty9PpiKw5riGNP89DdrLHgXC+aBXbD+3Wc=";
+  cargoHash = "sha256-jXTeA1hEvn3Oi1PMFuOeTFkNsazcSCD3w3Psr1clrlY=";
 
   checkFlags = [
     # Skip interactive tests
