From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-evict-pod: 0.0.14 -> 0.0.15
Date: Thu, 19 Feb 2026 07:38:11 +0000
Message-ID: <492001.patch.3312c132a2fd@nixpkgs.nixlore.dev>
In-Reply-To: <492001@nixpkgs.nixlore.dev>
References: <492001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492001/commits/3312c132a2fd1ec1ea3832ea700e45899d727a77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-evict-pod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-evict-pod/package.nix b/pkgs/by-name/ku/kubectl-evict-pod/package.nix
index 5c351915ec8d..a98eed78965c 100644
--- a/pkgs/by-name/ku/kubectl-evict-pod/package.nix
+++ b/pkgs/by-name/ku/kubectl-evict-pod/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-evict-pod";
-  version = "0.0.14";
+  version = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "rajatjindal";
     repo = "kubectl-evict-pod";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Z1NIueonjyO2GHulBbXbsQtX7V/Z95GUoZv9AqjLIR0=";
+    sha256 = "sha256-s4u9g24xBhJsymjY+AEtzybY88Q7Ajj7xgIAD2OZt9U=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-1D+AnC5h/9wJc4I0+0bitOS1kCDiIb0L4xvnOo/T2os=";
 
   meta = {
     description = "This plugin evicts the given pod and is useful for testing pod disruption budget rules";
