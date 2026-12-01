From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usage: 7.3.0 -> 7.5.0
Date: Tue, 01 Dec 2026 13:50:02 +0000
Message-ID: <596118.patch.4ad90987951c@nixpkgs.nixlore.dev>
In-Reply-To: <596118@nixpkgs.nixlore.dev>
References: <596118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596118/commits/4ad90987951c2b6d19d6cb0f30c6cb5db4dcc987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
index 496e8f219935..e4772d2752ac 100644
--- a/pkgs/by-name/us/usage/package.nix
+++ b/pkgs/by-name/us/usage/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usage";
-  version = "7.3.0";
+  version = "7.5.0";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "usage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ldtv/Nb8YA9ov4vFCZm4dFWjp4rKvxPbM2lCk/qPU2A=";
+    hash = "sha256-sH8LJXFL82/6vZ/sTP8C+mTifFhAa6wnw69OFow8k1w=";
   };
 
-  cargoHash = "sha256-urmz4ygdnqVrXoFHleASsLdEodUFQDZGnxgzT2f3QzU=";
+  cargoHash = "sha256-4vWzaV+t7ilqcGWlRuK7AoZ2hWu+hO6v0ccEMAatL3A=";
 
   # Upstream's releases ship only the `usage` binary.
   cargoBuildFlags = [
