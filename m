From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2026-04-27 -> 0.2-unstable-2026-05-05
Date: Tue, 05 May 2026 20:53:00 +0000
Message-ID: <517023.patch.480354bb9d8f@nixpkgs.nixlore.dev>
In-Reply-To: <517023@nixpkgs.nixlore.dev>
References: <517023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517023/commits/480354bb9d8fbfe630483248235c85358dd81290
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 483ff4f0e428..d357aaa60729 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2026-04-27";
+  version = "0.2-unstable-2026-05-05";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "1a26145d95835096b3e86e8b2376c5650159b6c6";
+    rev = "e79d8d82918689a83e6bc74f71ce5cef85197c1c";
     fetchSubmodules = true;
-    hash = "sha256-xVNz9B3a6khlA7omv1+vJDreLrVNAFpcLBxPPx36/5E=";
+    hash = "sha256-zwnx5HlEJ6eUMu+9JAbxjpS4aKJbuNLfxekFqTtjq60=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
