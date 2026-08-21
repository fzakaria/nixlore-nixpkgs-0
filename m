From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmc: 6.10.0 -> 6.11.0
Date: Fri, 21 Aug 2026 07:47:24 +0000
Message-ID: <554971.patch.1a93c4914dfa@nixpkgs.nixlore.dev>
In-Reply-To: <554971@nixpkgs.nixlore.dev>
References: <554971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554971/commits/1a93c4914dfa7456342983b070febce49b445041
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
 pkgs/by-name/cb/cbmc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index 192a42a18d6d..6989b07e0644 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cbmc";
-  version = "6.10.0";
+  version = "6.11.0";
 
   src = fetchFromGitHub {
     owner = "diffblue";
     repo = "cbmc";
     tag = "cbmc-${finalAttrs.version}";
-    hash = "sha256-GCagpb2TFhOEH+lzMth+PWiJxlEw0L+H1DYUEQoMF3g=";
+    hash = "sha256-GHpgcGBE/AAhTVxGVzTPMdZ8BkuXa7/OgMumZJ8ENRc=";
   };
 
   srcglucose = fetchFromGitHub {
