From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ds4u: 0.1.3 -> 0.1.4
Date: Thu, 26 Nov 2026 20:49:46 +0000
Message-ID: <593839.patch.3bbac9ec7ec0@nixpkgs.nixlore.dev>
In-Reply-To: <593839@nixpkgs.nixlore.dev>
References: <593839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593839/commits/3bbac9ec7ec08c18a8b1a6898ac0437cd0b81b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/ds4u/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
index c59c825701a5..81c6ed680f23 100644
--- a/pkgs/by-name/ds/ds4u/package.nix
+++ b/pkgs/by-name/ds/ds4u/package.nix
@@ -23,7 +23,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ds4u";
-  version = "0.1.3";
+  version = "0.1.4";
   __structuredAttrs = true;
 
   src = fetchFromGitea {
@@ -31,10 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "deadYokai";
     repo = "ds4u";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rft8aajPprTgktACKzIDrl4AIn7i010ymNuleDfhX7Y=";
+    hash = "sha256-UzRhZarFNLQpRZOHpoqqwaoLCcCC25jYtCi0A+47Hec=";
   };
 
-  cargoHash = "sha256-rECEkUGpH3eK/P5oWwb7O1EfI5aZvmxgaZkQ86ut0Nc=";
+  cargoHash = "sha256-ebkf1LLI/3Dzq1hV6CQ/VFbdkX1zJt4KyKDS2oOYUmk=";
 
   nativeBuildInputs = [
     pkg-config
