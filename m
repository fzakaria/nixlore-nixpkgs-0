From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.9.1 -> 1.9.2
Date: Thu, 28 Aug 2025 09:13:17 +0000
Message-ID: <437845.patch.657d5e62d844@nixpkgs.nixlore.dev>
In-Reply-To: <437845@nixpkgs.nixlore.dev>
References: <437845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437845/commits/657d5e62d844649540c3d1e04f07634fdf65727c
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index c2289acd3683..611cd6be7724 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -28,16 +28,16 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-r0/HtRWdlDV749yT2pMnKqQKKYm6FPpcy3eul6M8iDQ=";
+    hash = "sha256-PjZJQHB2Ihcnif2VCPalycY71jvuteQza70AT0Azvo4=";
   };
 
-  npmDepsHash = "sha256-OygskQhveT9CiymOOd5gx+aR9v3nMUZj72k/om3IF/c=";
+  npmDepsHash = "sha256-//9AgEUQQKY/qmy5X6PBVqgFDa/QNe+K8o1eiSkwEIs=";
 
   nativeBuildInputs = [
     esbuild
