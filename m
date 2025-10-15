From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pplatex: unstable-2023-04-18 -> 1.0-unstable-2025-05-07
Date: Wed, 15 Oct 2025 12:11:49 +0000
Message-ID: <452234.patch.57d97b3d284f@nixpkgs.nixlore.dev>
In-Reply-To: <452234@nixpkgs.nixlore.dev>
References: <452234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452234/commits/57d97b3d284f07fb91683edfd3836bfc23ded2dc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pplatex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pp/pplatex/package.nix b/pkgs/by-name/pp/pplatex/package.nix
index 9226ee26543e..d56f6f5d938d 100644
--- a/pkgs/by-name/pp/pplatex/package.nix
+++ b/pkgs/by-name/pp/pplatex/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pplatex";
-  version = "unstable-2023-04-18";
+  version = "1.0-unstable-2025-05-07";
 
   src = fetchFromGitHub {
     owner = "stefanhepp";
     repo = "pplatex";
-    rev = "8487b00b25127d9a4883e878000f4be6f89d56d5";
-    sha256 = "sha256-wPPJBn/UfmTWsD5JOg6po83Qn4qlpwgsPUV3iJzw5KU=";
+    rev = "9f6cfb23c3b578f14ad2664cd754cb4a66dc790e";
+    sha256 = "sha256-vI7CujOn2J4qWiykTQj8wyRmfeTDvR0eiFKB2ElTNUk=";
   };
 
   nativeBuildInputs = [
