From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tpm2-tss: 4.2.1 -> 4.2.2
Date: Sun, 15 Nov 2026 01:27:17 +0000
Message-ID: <588420.patch.77816dbc8bf6@nixpkgs.nixlore.dev>
In-Reply-To: <588420@nixpkgs.nixlore.dev>
References: <588420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588420/commits/77816dbc8bf63be6ec06f5092d7b5e58ceca2173
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.2
diff: https://github.com/tpm2-software/tpm2-tss/compare/4.2.1...4.2.2

Fixes: GHSA-89w7-5q38-fgm3
---
 pkgs/by-name/tp/tpm2-tss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tpm2-tss/package.nix b/pkgs/by-name/tp/tpm2-tss/package.nix
index 0947ca338d32..7dec13e4bd44 100644
--- a/pkgs/by-name/tp/tpm2-tss/package.nix
+++ b/pkgs/by-name/tp/tpm2-tss/package.nix
@@ -30,13 +30,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tpm2-tss";
-  version = "4.2.1";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = "tpm2-tss";
     tag = finalAttrs.version;
-    hash = "sha256-+vsoANS3dLK+96sD6jFpbUZ8ut1f3U5RYbfWVtxRCzc=";
+    hash = "sha256-+/eAa1yJZlwrkhVyZ4pFklAK1dW6LdbPOZB7XVtJVT0=";
   };
 
   outputs = [
