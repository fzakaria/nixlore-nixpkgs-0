From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins.autolock: 0.2.2 -> 0.3.0
Date: Tue, 13 Oct 2026 00:39:39 +0000
Message-ID: <573425.patch.afbbc8c48c89@nixpkgs.nixlore.dev>
In-Reply-To: <573425@nixpkgs.nixlore.dev>
References: <573425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573425/commits/afbbc8c48c890ac94040c68c1c4650d7d8e06b7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/autolock.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix b/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
index 00c8153dcf02..7c9b8508ae54 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zellij-autolock";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "fresh2dev";
     repo = "zellij-autolock";
     tag = finalAttrs.version;
-    hash = "sha256-uU7wWSdOhRLQN6cG4NvA9yASlvRwB6gggX89B5K9dyQ=";
+    hash = "sha256-HnFZgDT3jmjWPqbmHLos5pzwYjudYqeqSeV7t+LYMN0=";
   };
 
-  cargoHash = "sha256-ULBQN+EBvyEIdoaLpiMNqoDEQ8Lu0Sc3OeweuKMiIU0=";
+  cargoHash = "sha256-sTzSc/m7JtbDB3xHfcXn7hjzaZJRvAKh1OIHrhLemZo=";
 
   meta = {
     description = "Autolock Zellij when certain processes open";
