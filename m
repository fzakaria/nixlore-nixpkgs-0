From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-view-secret: 0.16.0 -> 0.17.0
Date: Mon, 09 Nov 2026 08:07:47 +0000
Message-ID: <585311.patch.f9615734f962@nixpkgs.nixlore.dev>
In-Reply-To: <585311@nixpkgs.nixlore.dev>
References: <585311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585311/commits/f9615734f96222bd40b4c774f9c7d1f176d210a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-view-secret/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-view-secret/package.nix b/pkgs/by-name/ku/kubectl-view-secret/package.nix
index 77840712ca35..d2b0234b61cf 100644
--- a/pkgs/by-name/ku/kubectl-view-secret/package.nix
+++ b/pkgs/by-name/ku/kubectl-view-secret/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-view-secret";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "elsesiy";
     repo = "kubectl-view-secret";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U030TzoYoSjJpohv/yeR8MVrpfIwO578I/KCIPxBj5k=";
+    hash = "sha256-EiazHsK3bljHnT4WVQBPa9Ps0/Db4xCZr+QYW0gCgsE=";
   };
 
-  vendorHash = "sha256-EiSqk957zurwlL0qhvRAHKQCVpmmZhDFbdplWfRg2Ec=";
+  vendorHash = "sha256-ZlSqZSFSChdaGv/dkTBp4gzI30mSsTVkIKPpMqc5Gmo=";
 
   subPackages = [ "./cmd/" ];
 
