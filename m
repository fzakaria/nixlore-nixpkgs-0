From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-path-of-building: 0.3.4 -> 0.3.5
Date: Thu, 26 Nov 2026 17:36:46 +0000
Message-ID: <593736.patch.80bbd223178c@nixpkgs.nixlore.dev>
In-Reply-To: <593736@nixpkgs.nixlore.dev>
References: <593736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593736/commits/80bbd223178c013803d0b86b9f1486548f6bea38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-path-of-building/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index 29e99889c65b..6438141d6e48 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -20,16 +20,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-path-of-building";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "meehl";
     repo = "rusty-path-of-building";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2FpiOX7JROAWbdPFwa1HaZxW+yMU8wM/Qu6ld3CDwHM=";
+    hash = "sha256-w+mbPFus+a91wZsCxK/vlQjnwHEjTeRKJK7MRUbelTw=";
   };
 
-  cargoHash = "sha256-HvKvkwZyd7MQ81Ru9rl67F8zL4kW6O8QoupLk1KjjKg=";
+  cargoHash = "sha256-FAJxHua7C/11Lwo2bzXSaenBujthTr92QvNmhCDf7Kw=";
 
   nativeBuildInputs = [
     pkg-config
