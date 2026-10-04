From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reco: 5.2.1 -> 5.2.2
Date: Sun, 04 Oct 2026 11:22:05 +0000
Message-ID: <570129.patch.9a5e836ac741@nixpkgs.nixlore.dev>
In-Reply-To: <570129@nixpkgs.nixlore.dev>
References: <570129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570129/commits/9a5e836ac741df887eae3428c6b0738f135aa6bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
index 64efebe5a707..2c5c50355e0f 100644
--- a/pkgs/by-name/re/reco/package.nix
+++ b/pkgs/by-name/re/reco/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reco";
-  version = "5.2.1";
+  version = "5.2.2";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "reco";
     rev = finalAttrs.version;
-    hash = "sha256-Vy4T3iL1ADcegs69Oa6v5cCjaqYIy1SqzGPKdCwV2n8=";
+    hash = "sha256-la65xIiAtvFTWJhUEbSg7Tm+LVpPP+Uy9e4ms8AHrA8=";
   };
 
   nativeBuildInputs = [
