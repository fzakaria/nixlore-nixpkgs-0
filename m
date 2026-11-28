From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tack: 1.0.1 -> 2.0.0
Date: Sat, 28 Nov 2026 15:53:01 +0000
Message-ID: <594613.patch.1912be7fecf1@nixpkgs.nixlore.dev>
In-Reply-To: <594613@nixpkgs.nixlore.dev>
References: <594613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594613/commits/1912be7fecf1e95b57697fbb2d2acc83b5db241d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I60e8f0d66caa2d703a6b07555928ca7b6a6a6964
(cherry picked from commit 67d54b2212941c0d5b42baba0fb125c2d5bec44e)
---
 pkgs/by-name/ta/tack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 3e6f387e3db9..6f96e199e388 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -8,17 +8,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tack";
-  version = "1.0.1";
+  version = "2.0.0";
   src = fetchFromGitHub {
     owner = "manic-systems";
     repo = "tack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2wwH6pzL2vzffXKuMQwVMbUhfRubDwjPbrqdcbcJZqA=";
+    hash = "sha256-CUECELH3ty3Imlmbt88IC+ZkUxHPyd3FHuN9WWG4P+c=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-xTSLcORGg6nUzi+1Th74+/egs/zKT4qmnemLUosCtXQ=";
+  cargoHash = "sha256-J0U1vSjiqMMFhSJTJlOmV/9BY8Bzc/ijG2HRcgSqm+w=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zstd ];
