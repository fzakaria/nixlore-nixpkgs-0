From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/77] lixPackageSets.git.lix: 2.95.0-pre-20260317 -> 2.96.0-pre-20260318
Date: Thu, 02 Apr 2026 13:19:38 +0000
Message-ID: <506019.patch.9449884f4b0a@nixpkgs.nixlore.dev>
In-Reply-To: <506019@nixpkgs.nixlore.dev>
References: <506019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506019/commits/9449884f4b0a660ffa8bc0d157b68fd407f9c3d7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 1d95ef9a66ee..ecc3dc6c342e 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -283,14 +283,14 @@ lib.makeExtensible (
       attrName = "git";
 
       lix-args = rec {
-        version = "2.96.0-pre-20260317_${builtins.substring 0 12 src.rev}";
+        version = "2.96.0-pre-20260318_${builtins.substring 0 12 src.rev}";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
-          rev = "96db7c79cf2a9a06725360b0d12e5de583bef07d";
-          hash = "sha256-Ixwk38HArs7MZXxdWRkSZFzUhUdlCro+8+M/sO+fE/Y=";
+          rev = "8294cd534b2f01ee967b28aa73fcab1535d62b3d";
+          hash = "sha256-BFijbNDCrfzpDdW+gNauP25QsTvEZ39dygWEI/RYeyY=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
