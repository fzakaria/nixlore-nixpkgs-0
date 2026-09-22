From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.exllamav3: clean up
Date: Tue, 22 Sep 2026 17:12:41 +0000
Message-ID: <565935.patch.ee17d72f63ca@nixpkgs.nixlore.dev>
In-Reply-To: <565935@nixpkgs.nixlore.dev>
References: <565935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565935/commits/ee17d72f63ca0919c1059a58f175cefc3b7105be
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exllamav3/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index 94d9fdd225d2..09c46b21784b 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -7,7 +7,6 @@
 
   setuptools,
 
-  flash-linear-attention,
   llguidance,
   marisa-trie,
   ninja,
@@ -68,7 +67,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   ];
 
   dependencies = [
-    flash-linear-attention # Upstream vendors it instead
+    # Upstream has a vendored modified flash-linear-attention
     llguidance
     marisa-trie
     numpy
