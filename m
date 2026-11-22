From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecolor: 0.8.0 -> 0.9.0
Date: Sun, 22 Nov 2026 14:24:08 +0000
Message-ID: <591747.patch.f23ee1e778c8@nixpkgs.nixlore.dev>
In-Reply-To: <591747@nixpkgs.nixlore.dev>
References: <591747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591747/commits/f23ee1e778c8beee7e65393b3ea9184c14c0c783
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecolor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubecolor/package.nix b/pkgs/by-name/ku/kubecolor/package.nix
index 8eeca683c5c9..3401f3f0971b 100644
--- a/pkgs/by-name/ku/kubecolor/package.nix
+++ b/pkgs/by-name/ku/kubecolor/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubecolor";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "kubecolor";
     repo = "kubecolor";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ePjiWDvNWZ3RnB5Lz3K7BhWCnlsz458Nj1KauYze55I=";
+    sha256 = "sha256-EtueXrmlSQJPV2IpvO8vZ7/TqF1FsF7MAcEL6LUhHUQ=";
   };
 
-  vendorHash = "sha256-z3I5XP/ZebZeSSM/+dzJvPG1OK7fFW2vVYPHLhhG1xo=";
+  vendorHash = "sha256-AE2HYSk8o/HztgjPdRvgS4dWnH9GL5U+u/3AomzST/U=";
 
   ldflags = [
     "-s"
