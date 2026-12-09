From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidcraft: 0.52.0 -> 0.59.0
Date: Wed, 09 Dec 2026 10:38:54 +0000
Message-ID: <599778.patch.224edf6b50b4@nixpkgs.nixlore.dev>
In-Reply-To: <599778@nixpkgs.nixlore.dev>
References: <599778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599778/commits/224edf6b50b4dc7d2c6a4e0daefb310fd0237af8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 2eb9d59693a6..d9c236f99a65 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.52.0";
+  version = "0.59.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0F5rQaR9vBoti1kYkiXRwaf4RfjxZWUl0jIn4hmxLGY=";
+    hash = "sha256-G7qFrCPsZ4dGlEP0qek6mrN+VYXfPp7cxQEdXaAYqxY=";
   };
 
-  cargoHash = "sha256-K69C0MNYJzwr5VjqHe98C7K80jN0OQ4qmC3evuE+ssc=";
+  cargoHash = "sha256-nTeRaXDk4WztDugORFFl7IFCZC/gJ0nsvosceA85IfY=";
 
   cargoBuildFlags = [
     "-p"
