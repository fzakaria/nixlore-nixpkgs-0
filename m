From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: 1.4.31 -> 1.4.32
Date: Wed, 18 Nov 2026 22:21:18 +0000
Message-ID: <590109.patch.abb8f761e314@nixpkgs.nixlore.dev>
In-Reply-To: <590109@nixpkgs.nixlore.dev>
References: <590109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590109/commits/abb8f761e3142a62cc9a11ccc957ec6f8fc662ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 37a94fbc46ed..47ae394c6513 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
-  version = "1.4.31";
+  version = "1.4.32";
 
   src = fetchFromGitLab {
     owner = "BuildGrid";
     repo = "buildbox/buildbox";
     tag = finalAttrs.version;
-    hash = "sha256-REQx+jlDDTeBp9wiIujWw4qpksJiKAmPPEcb+HUUMtU=";
+    hash = "sha256-ZcyWIj3nPxzkXVBAgx8g5BHw2sO7DqFUQuGrXe05NWg=";
   };
 
   nativeBuildInputs = [
