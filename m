From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nono: 0.5.0 -> 0.34.0
Date: Tue, 03 Mar 2026 11:15:39 +0000
Message-ID: <496179.patch.4420069279e6@nixpkgs.nixlore.dev>
In-Reply-To: <496179@nixpkgs.nixlore.dev>
References: <496179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496179/commits/4420069279e64efa66fb7b7554599e72c24fabe1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nono/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 6d626bfe9e95..ed426691f8f2 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nono";
-  version = "0.5.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "always-further";
     repo = "nono";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-32PiM84dwZ3dPIAIak1DL3iencguXCzehFCDsulDyhI=";
+    hash = "sha256-4lXjEPNwonocTxqVYy48vgF0DjZ9apFjvf4tBgzEF3s=";
   };
 
-  cargoHash = "sha256-nE0vVBThXnqo8VnFCkOyqhpZZ40MIkXSqUoJUZcDVhE=";
+  cargoHash = "sha256-6LirJHNACPJlS9U4eAAVqWyy6RoITTjzwKAczfT49gc=";
 
   nativeBuildInputs = [
     pkg-config
