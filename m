From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mod-upgrade: 0.12.0 -> 0.13.0
Date: Mon, 19 Oct 2026 17:10:21 +0000
Message-ID: <576049.patch.fb68289f7a1b@nixpkgs.nixlore.dev>
In-Reply-To: <576049@nixpkgs.nixlore.dev>
References: <576049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576049/commits/fb68289f7a1bce9c326a9b8063146ff3dbb5a44c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mod-upgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-mod-upgrade/package.nix b/pkgs/by-name/go/go-mod-upgrade/package.nix
index fac529f9775c..6537fad2b58d 100644
--- a/pkgs/by-name/go/go-mod-upgrade/package.nix
+++ b/pkgs/by-name/go/go-mod-upgrade/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "go-mod-upgrade";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "oligot";
     repo = "go-mod-upgrade";
     tag = "v${version}";
-    hash = "sha256-eBes8PDx3E8hAcSXiRmEJTelsm7EWtI3Ffsl5RIAVJ8=";
+    hash = "sha256-7xS8KFsp4fDUgLhCwdIDDHR1yM8TpO3IMpgG1VP/2D0=";
   };
 
-  vendorHash = "sha256-92lKUBkSx5Rvm1FfZLAd3LZS+TPAasRYOMFLTt/QzXc=";
+  vendorHash = "sha256-U6v8gxOca1p69Ec2pAO95sYtbaI7OyiJ1uFgqrZ3xr0=";
 
   ldflags = [
     "-X main.version=${version}"
