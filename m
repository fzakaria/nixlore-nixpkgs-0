From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] motoc: 0.3.6 -> 0.4.0
Date: Wed, 05 Aug 2026 16:51:42 +0000
Message-ID: <549591.patch.524097507612@nixpkgs.nixlore.dev>
In-Reply-To: <549591@nixpkgs.nixlore.dev>
References: <549591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549591/commits/5240975076124958a1512dc3384e207c87f7e1a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/motoc/package.nix b/pkgs/by-name/mo/motoc/package.nix
index a4240170eea1..8a8ae19eda33 100644
--- a/pkgs/by-name/mo/motoc/package.nix
+++ b/pkgs/by-name/mo/motoc/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "motoc";
-  version = "0.3.6";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "galister";
     repo = "motoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j3Ti2YnZGTkiqC32jnaBaWQ+g4L9+ZiSbanfUxdqMN4=";
+    hash = "sha256-XvqI6rwy7AOWjJNojs/nk5RsN/BUVTlx8GACiot0pUY=";
   };
 
-  cargoHash = "sha256-fQFuKqcDqqtsh4GxoBuFF6gyd6mV5PjCntPbCdQU41A=";
+  cargoHash = "sha256-SLNnRXCavAyOqbKvzsG660yTK5Bcff/VM+EQ1K3npng=";
 
   buildInputs = [
     openxr-loader
