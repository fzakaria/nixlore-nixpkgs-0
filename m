From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] losslesscut: 3.68.0 -> 3.68.1
Date: Wed, 27 May 2026 01:06:28 +0000
Message-ID: <524654.patch.2a460053fc87@nixpkgs.nixlore.dev>
In-Reply-To: <524654@nixpkgs.nixlore.dev>
References: <524654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524654/commits/2a460053fc870d06525e576bc1fbeece8ec74cdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index f5f0e59e673f..2ffcfc3aff6a 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
-  version = "3.68.0";
+  version = "3.68.1";
 
   src = fetchFromGitHub {
     owner = "mifi";
     repo = "lossless-cut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LNh9F2aKxVegZTAPuEAqo2f78ynGMgnpwnDXEP1u2+M=";
+    hash = "sha256-9eyfhJDQD3cYTZ3rdASS2fSloPa+/dvxSBmYQhKcPXo=";
   };
 
   patches = [
