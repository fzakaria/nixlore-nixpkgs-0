From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecolor: 0.7.1 -> 0.8.0
Date: Sat, 19 Sep 2026 19:56:42 +0000
Message-ID: <565030.patch.98cf8d6e8a66@nixpkgs.nixlore.dev>
In-Reply-To: <565030@nixpkgs.nixlore.dev>
References: <565030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565030/commits/98cf8d6e8a66f66d638f656d6e571ea4591be995
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecolor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubecolor/package.nix b/pkgs/by-name/ku/kubecolor/package.nix
index 398d25cb6a05..8eeca683c5c9 100644
--- a/pkgs/by-name/ku/kubecolor/package.nix
+++ b/pkgs/by-name/ku/kubecolor/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubecolor";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "kubecolor";
     repo = "kubecolor";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-C/AKB4hUt56mWi1m4oH5PilHB8+NTzFccYDt+bg2ub0=";
+    sha256 = "sha256-ePjiWDvNWZ3RnB5Lz3K7BhWCnlsz458Nj1KauYze55I=";
   };
 
-  vendorHash = "sha256-XJoKoLKGR3iGgTT9PUpxhC8clzcafqshyvuCfYCv954=";
+  vendorHash = "sha256-z3I5XP/ZebZeSSM/+dzJvPG1OK7fFW2vVYPHLhhG1xo=";
 
   ldflags = [
     "-s"
