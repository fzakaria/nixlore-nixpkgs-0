From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeflate: 1.26 -> 1.27
Date: Tue, 01 Dec 2026 07:52:48 +0000
Message-ID: <595996.patch.73cc18d6e74f@nixpkgs.nixlore.dev>
In-Reply-To: <595996@nixpkgs.nixlore.dev>
References: <595996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595996/commits/73cc18d6e74f4901b8f1aabad0a7a8bdcddf3cc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdeflate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdeflate/package.nix b/pkgs/by-name/li/libdeflate/package.nix
index 210e24ca6ae4..98d3dfc9b978 100644
--- a/pkgs/by-name/li/libdeflate/package.nix
+++ b/pkgs/by-name/li/libdeflate/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeflate";
-  version = "1.26";
+  version = "1.27";
 
   src = fetchFromGitHub {
     owner = "ebiggers";
     repo = "libdeflate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QVF2XL8Qu3mTszKKtx+8BExkTGkpMANXjkAe3XXPUJQ=";
+    hash = "sha256-G2sstputKD0JGskQVVzk6sOZLFS6Pqn5368T6oRomWE=";
   };
 
   cmakeFlags = [
