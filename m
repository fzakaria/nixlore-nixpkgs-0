From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maddy: 0.9.5 -> 0.9.6
Date: Sun, 04 Oct 2026 15:12:04 +0000
Message-ID: <570184.patch.977ac40750e7@nixpkgs.nixlore.dev>
In-Reply-To: <570184@nixpkgs.nixlore.dev>
References: <570184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570184/commits/977ac40750e7a111eb6cae06ff484aff86278e4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/foxcpp/maddy/compare/v0.9.5...v0.9.6
(cherry picked from commit 827799ce05a37176ba893140f9a3eea86d1c10bc)
---
 pkgs/by-name/ma/maddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maddy/package.nix b/pkgs/by-name/ma/maddy/package.nix
index 6221bbf256dd..5373a73f77d6 100644
--- a/pkgs/by-name/ma/maddy/package.nix
+++ b/pkgs/by-name/ma/maddy/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "maddy";
-  version = "0.9.5";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "foxcpp";
     repo = "maddy";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Lt5uj7DCu6Tx47Xdzg+CjGN543LCj2x8ph+1wvD3GCQ=";
+    sha256 = "sha256-p/rg/7IERBBel6dX7FnrtE76WYLtaYXmBmRMfAdJ1XU=";
   };
 
-  vendorHash = "sha256-8dMS2kFlQ762u4Ifv1O1Capr8Jb7wsQuHSsJvHwa0j0=";
+  vendorHash = "sha256-6/b82Cnva6pFJ8WfMYnYrr2BDa+3g7PXMvGRlqtoJ2o=";
 
   tags = [ "libpam" ];
 
