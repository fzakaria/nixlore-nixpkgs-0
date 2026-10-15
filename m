From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-l-theme: 2.0.8 -> 2.0.9
Date: Thu, 15 Oct 2026 14:43:48 +0000
Message-ID: <574485.patch.06fbe30ae06b@nixpkgs.nixlore.dev>
In-Reply-To: <574485@nixpkgs.nixlore.dev>
References: <574485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574485/commits/06fbe30ae06bb3001264a4e99e08d8b3cbaf6507
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-l-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-theme/package.nix b/pkgs/by-name/mi/mint-l-theme/package.nix
index c011b3d7b9f7..19405d1a3666 100644
--- a/pkgs/by-name/mi/mint-l-theme/package.nix
+++ b/pkgs/by-name/mi/mint-l-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mint-l-theme";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-theme";
     tag = finalAttrs.version;
-    hash = "sha256-mY1hujZXUkBYuYoQSPykvvD53SEwPVzhuwIkdLJD8+U=";
+    hash = "sha256-RLCxWKLmEibYOfLQrtHZ1Dh1mRhDdwo5sbcOpqRvCXM=";
   };
 
   nativeBuildInputs = [
