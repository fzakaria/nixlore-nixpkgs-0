From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misconfig-mapper: 1.18.5 -> 1.19.0
Date: Thu, 29 Oct 2026 03:04:41 +0000
Message-ID: <580359.patch.a6723c994d32@nixpkgs.nixlore.dev>
In-Reply-To: <580359@nixpkgs.nixlore.dev>
References: <580359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580359/commits/a6723c994d3265c1812952a8130854284a98153d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misconfig-mapper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/misconfig-mapper/package.nix b/pkgs/by-name/mi/misconfig-mapper/package.nix
index 23ab8bf92c5d..fa346f3a6818 100644
--- a/pkgs/by-name/mi/misconfig-mapper/package.nix
+++ b/pkgs/by-name/mi/misconfig-mapper/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "misconfig-mapper";
-  version = "1.18.5";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "intigriti";
     repo = "misconfig-mapper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XP1acl6LkMfY2UeJEJLQkmjlafctlhj0A0gZhjT3vn4=";
+    hash = "sha256-zbdmSjFJHETEHpUX78RniMpr1jaH0MmUD/qCJXTOCck=";
   };
 
-  vendorHash = "sha256-FS1i9haNw79WXvxuyXALHcGscTh0dzPZE2Cen/G4DPc=";
+  vendorHash = "sha256-fh6IoeCpYn8bzdh7oeRlm02WQMEPf1VEjAjtI8bpDys=";
 
   ldflags = [
     "-s"
