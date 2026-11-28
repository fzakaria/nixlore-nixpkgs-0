From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbirds: 1.7.0 -> 1.8.0
Date: Sat, 28 Nov 2026 11:23:42 +0000
Message-ID: <594541.patch.d558bc10f075@nixpkgs.nixlore.dev>
In-Reply-To: <594541@nixpkgs.nixlore.dev>
References: <594541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594541/commits/d558bc10f0758a7f651ca32338e4a3e4242c8b1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbirds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cb/cbirds/package.nix b/pkgs/by-name/cb/cbirds/package.nix
index 974bc93be4f8..4666f15a3fef 100644
--- a/pkgs/by-name/cb/cbirds/package.nix
+++ b/pkgs/by-name/cb/cbirds/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cbirds";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "clainstone";
     repo = "cbirds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c6EDQe+hyhhENRU1OGQbCg/uLCdDmaZFfNs5AxuOpUc=";
+    hash = "sha256-On0vRhDARTyxoHSIcQCpMlGLKBOCJL9nM6876qdcS2Y=";
   };
 
   strictDeps = true;
