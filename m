From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seadrive-fuse: 3.0.26 -> 3.0.27
Date: Thu, 22 Oct 2026 20:54:21 +0000
Message-ID: <577531.patch.54d5a86e7ff4@nixpkgs.nixlore.dev>
In-Reply-To: <577531@nixpkgs.nixlore.dev>
References: <577531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577531/commits/54d5a86e7ff43a4f5ffb7bd86a771c0eb2cc37b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-fuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
index afb6879f311d..7ccfac68712c 100644
--- a/pkgs/by-name/se/seadrive-fuse/package.nix
+++ b/pkgs/by-name/se/seadrive-fuse/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seadrive-fuse";
-  version = "3.0.26";
+  version = "3.0.27";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seadrive-fuse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cX/cvEFvbk19kfnL83gxW3JMJpUnN7ycZACpCO2XQ/w=";
+    hash = "sha256-qP0DfZcEiE8FppcPDSmRO6pe3s5W0G1tXdVS5Ya9MJ8=";
   };
 
   nativeBuildInputs = [
