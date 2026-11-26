From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-ofi-nccl: 1.22.0 -> 1.23.0
Date: Thu, 26 Nov 2026 20:49:33 +0000
Message-ID: <593838.patch.764965e9735e@nixpkgs.nixlore.dev>
In-Reply-To: <593838@nixpkgs.nixlore.dev>
References: <593838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593838/commits/764965e9735ef33007a55bbc0ad3feb1c16f7f02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index 67d34bd3ff05..a160d31976b4 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-ofi-nccl";
-  version = "1.22.0";
+  version = "1.23.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-ofi-nccl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jnT8V4KHixUJ8EKwQydC3suVejLJ1GbRx6iLSBPLfR8=";
+    hash = "sha256-4yK/oV6XVHTQ8Ywiw3ephV6bx9m5ly+oxxMRHsFTZkw=";
   };
 
   nativeBuildInputs = [
