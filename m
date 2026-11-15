From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tpm2-tss: explicitly name repo, use tag
Date: Sun, 15 Nov 2026 01:27:16 +0000
Message-ID: <588420.patch.47b35989832c@nixpkgs.nixlore.dev>
In-Reply-To: <588420@nixpkgs.nixlore.dev>
References: <588420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588420/commits/47b35989832c134a1d79a64587c2f04f1bcf7e5a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these are both generally recommended practices. doesn't matter a ton,
but why not.
---
 pkgs/by-name/tp/tpm2-tss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tpm2-tss/package.nix b/pkgs/by-name/tp/tpm2-tss/package.nix
index 87b59dc1642f..0947ca338d32 100644
--- a/pkgs/by-name/tp/tpm2-tss/package.nix
+++ b/pkgs/by-name/tp/tpm2-tss/package.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
-    repo = finalAttrs.pname;
-    rev = finalAttrs.version;
+    repo = "tpm2-tss";
+    tag = finalAttrs.version;
     hash = "sha256-+vsoANS3dLK+96sD6jFpbUZ8ut1f3U5RYbfWVtxRCzc=";
   };
 
