From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umr: 1.0.10 -> 1.0.8
Date: Fri, 06 Nov 2026 07:44:59 +0000
Message-ID: <583904.patch.d3cefb6eb860@nixpkgs.nixlore.dev>
In-Reply-To: <583904@nixpkgs.nixlore.dev>
References: <583904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583904/commits/d3cefb6eb86018a5c048afe4ab1910cac26aaa78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umr/package.nix b/pkgs/by-name/um/umr/package.nix
index 22ecfd07f1b6..8545233c3d9e 100644
--- a/pkgs/by-name/um/umr/package.nix
+++ b/pkgs/by-name/um/umr/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "umr";
-  version = "1.0.10";
+  version = "1.0.8";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "tomstdenis";
     repo = "umr";
     rev = finalAttrs.version;
-    hash = "sha256-i0pTcg1Y+G/nGZSbMtlg37z12gF4heitEl5L4gfVO9c=";
+    hash = "sha256-ODkTYHDrKWNvjiEeIyfsCByf7hyr5Ps9ytbKb3253bU=";
   };
 
   nativeBuildInputs = [
