From: "Carl Richard Theodor Schneider" <dev.github@crtified.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rlottie: 0.2-unstable-2026-08-11 -> 0.2-unstable-2026-09-01
Date: Tue, 01 Sep 2026 21:06:35 +0000
Message-ID: <558914.patch.8263b9b3021e@nixpkgs.nixlore.dev>
In-Reply-To: <558914@nixpkgs.nixlore.dev>
References: <558914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558914/commits/8263b9b3021e222c68d7fb09015f21514e9f1ea7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4e81c0f359ab63b9bf2b56b284f110c3eba8666)
---
 pkgs/by-name/rl/rlottie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index 8ad8e46f7e83..ee883a52fc86 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "rlottie";
-  version = "0.2-unstable-2026-08-11";
+  version = "0.2-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "rlottie";
-    rev = "27f2f23ece8a98f3e0a870e2c125faaac37e8904";
-    hash = "sha256-wEcdPKmS0f6C0A/Rg7vsZGoRi2Uv1EmA31BR2EmIlGg=";
+    rev = "25648aef19187b3f87f4d9420b8d761453ad4630";
+    hash = "sha256-sLjunpnQh1HCy5VLB8EpCTaGuBRPGCLhDovTzAAjAK0=";
   };
 
   nativeBuildInputs = [
