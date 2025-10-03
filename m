From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gl3w: 0-unstable-2025-08-02 -> 0-unstable-2025-09-23
Date: Fri, 03 Oct 2025 07:36:14 +0000
Message-ID: <448164.patch.faf44483b9db@nixpkgs.nixlore.dev>
In-Reply-To: <448164@nixpkgs.nixlore.dev>
References: <448164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448164/commits/faf44483b9dbb535b0debf7c8716c7e09f71c159
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gl3w/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gl3w/package.nix b/pkgs/by-name/gl/gl3w/package.nix
index 5ae67c5f4b54..d1137a0c780e 100644
--- a/pkgs/by-name/gl/gl3w/package.nix
+++ b/pkgs/by-name/gl/gl3w/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "gl3w";
-  version = "0-unstable-2025-08-02";
+  version = "0-unstable-2025-09-23";
 
   src = fetchFromGitHub {
     owner = "skaslev";
     repo = "gl3w";
-    rev = "96ebe5eded05aa699e8feb25f7bbc9f1c821a207";
-    hash = "sha256-Juv1LI8bw/dU/SKmtoOqu8TrCf68uqkpesQ1leRox+E=";
+    rev = "97a85e153d7f43c8d2de8b776a33721e238ddb96";
+    hash = "sha256-cpB/8qo9dDyKPxD6mRriKGZf7N7ei1oL5JtM4jgXsAw=";
   };
 
   nativeBuildInputs = [
