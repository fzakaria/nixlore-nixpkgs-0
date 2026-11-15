From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: 4.2.1 -> 4.2.2
Date: Sun, 15 Nov 2026 18:34:22 +0000
Message-ID: <588696.patch.1c1ae4e50998@nixpkgs.nixlore.dev>
In-Reply-To: <588696@nixpkgs.nixlore.dev>
References: <588696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588696/commits/1c1ae4e50998eb392c753bb4c7655d6359630f0b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.2
diff: https://github.com/tpm2-software/tpm2-tss/compare/4.2.1...4.2.2

Fixes: GHSA-89w7-5q38-fgm3
Not-cherry-picked-because: file is in by-name on unstable
---
 pkgs/development/libraries/tpm2-tss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 4d620fea2c4d..2f355768363b 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tpm2-tss";
-  version = "4.2.1";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = finalAttrs.pname;
     rev = finalAttrs.version;
-    hash = "sha256-+vsoANS3dLK+96sD6jFpbUZ8ut1f3U5RYbfWVtxRCzc=";
+    hash = "sha256-+/eAa1yJZlwrkhVyZ4pFklAK1dW6LdbPOZB7XVtJVT0=";
   };
 
   outputs = [
