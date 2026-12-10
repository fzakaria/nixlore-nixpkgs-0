From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.zxing-cpp: 3.1.1 -> 3.2.1-pod1
Date: Thu, 10 Dec 2026 06:56:10 +0000
Message-ID: <600190.patch.7115fb078c68@nixpkgs.nixlore.dev>
In-Reply-To: <600190@nixpkgs.nixlore.dev>
References: <600190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600190/commits/7115fb078c68f57349f3939068158c0a572badb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 8a6b3e6b0a3e..e0024328b31c 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zxing-cpp";
-  version = "3.1.1";
+  version = "3.2.1-pod1";
 
   src = fetchFromGitHub {
     owner = "zxing-cpp";
     repo = "zxing-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dCqn2qYQGHY/nmwwkgd4uGoKp0YeQxWiHpS0Hhsm+UE=";
+    hash = "sha256-RHwzNvIgtAVSWCxpAeboU4QoeciPHIgBM5808InRg0w=";
   };
 
   strictDeps = true;
