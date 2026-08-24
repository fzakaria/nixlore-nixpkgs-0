From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caper: 0.9 -> 1.0
Date: Mon, 24 Aug 2026 20:46:56 +0000
Message-ID: <556203.patch.cd3765c32c1f@nixpkgs.nixlore.dev>
In-Reply-To: <556203@nixpkgs.nixlore.dev>
References: <556203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556203/commits/cd3765c32c1f04d0eab790862540a63489f6085f
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caper/package.nix b/pkgs/by-name/ca/caper/package.nix
index 56900ec36b8b..23d632b2f84e 100644
--- a/pkgs/by-name/ca/caper/package.nix
+++ b/pkgs/by-name/ca/caper/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "caper";
-  version = "0.9";
+  version = "1.0";
 
   src = fetchFromGitLab {
     owner = "niksu";
     repo = "caper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TSryjz0NrGdkc+6vmfBqsuVpV3N9FvteTFsVqpUcm0w=";
+    hash = "sha256-Ih7PSzPDZ7p+T/1SWE7xSS30uaGtL6kX64/doFAfhtQ=";
   };
 
   nativeBuildInputs = [
