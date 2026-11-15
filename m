From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashell: 0.11.0 -> 0.12.1
Date: Sun, 15 Nov 2026 07:26:47 +0000
Message-ID: <588498.patch.dea149e0bfd8@nixpkgs.nixlore.dev>
In-Reply-To: <588498@nixpkgs.nixlore.dev>
References: <588498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588498/commits/dea149e0bfd89558ca49594ea6d5b84beb62a6b4
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MalpenZibo/ashell/releases/tag/0.12.1
Diff: https://github.com/MalpenZibo/ashell/compare/0.11.0...0.12.1
---
 pkgs/by-name/as/ashell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 86decd6f9452..e6942ae6fedf 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -16,16 +16,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ashell";
-  version = "0.11.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "MalpenZibo";
     repo = "ashell";
     tag = finalAttrs.version;
-    hash = "sha256-mBbKWTA/mN5yJy6AUoJ3AzNYVvjSKuM7bS81B3RcMLY=";
+    hash = "sha256-ODf/QZAOrL8fHEpJmH7v0HEIbOKIqPqulOMvLrIEiSI=";
   };
 
-  cargoHash = "sha256-vc1aV7NOwfRrb1RUnpGyMJ6KXjcYicM4QyrBd5Q9P1A=";
+  cargoHash = "sha256-sw1Y6Xw9QbX2S0+qpjh5jaX9+wBlg3BdzfHac1f+7NQ=";
 
   nativeBuildInputs = [
     pkg-config
