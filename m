From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlcipher: 4.20.0 -> 4.21.0
Date: Tue, 01 Dec 2026 20:42:37 +0000
Message-ID: <596250.patch.6381c7fbe1e4@nixpkgs.nixlore.dev>
In-Reply-To: <596250@nixpkgs.nixlore.dev>
References: <596250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596250/commits/6381c7fbe1e4392e8c7c2c3f033ed259f464f0b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcipher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
index 75b2a21f6eb6..0e668cdf1bf6 100644
--- a/pkgs/by-name/sq/sqlcipher/package.nix
+++ b/pkgs/by-name/sq/sqlcipher/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlcipher";
-  version = "4.20.0";
+  version = "4.21.0";
 
   src = fetchFromGitHub {
     owner = "sqlcipher";
     repo = "sqlcipher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F93Irl8vn2TaznbpoRfqcFYOuXV7G/NvAjwdlCmKsY8=";
+    hash = "sha256-5UPj4v3xNFapi2GI1GQCFNEBAtGY3h+lbEySum0RH7E=";
   };
 
   nativeBuildInputs = [
