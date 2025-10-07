From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mod-upgrade: 0.11.0 -> 0.12.0
Date: Tue, 07 Oct 2025 11:33:21 +0000
Message-ID: <449476.patch.f008af3ce31a@nixpkgs.nixlore.dev>
In-Reply-To: <449476@nixpkgs.nixlore.dev>
References: <449476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449476/commits/f008af3ce31a3025321dd54d5ea1d3546767179e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mod-upgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-mod-upgrade/package.nix b/pkgs/by-name/go/go-mod-upgrade/package.nix
index 8642544afa2c..fac529f9775c 100644
--- a/pkgs/by-name/go/go-mod-upgrade/package.nix
+++ b/pkgs/by-name/go/go-mod-upgrade/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "go-mod-upgrade";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "oligot";
     repo = "go-mod-upgrade";
     tag = "v${version}";
-    hash = "sha256-RjP9Yt3jzLcgkPKFboMnOZw0qRJQzSRstQtadj8bzlI=";
+    hash = "sha256-eBes8PDx3E8hAcSXiRmEJTelsm7EWtI3Ffsl5RIAVJ8=";
   };
 
-  vendorHash = "sha256-Qx+8DfeZyNSTf5k4juX7+0IXT4zY2LJMuMw3e1HrxBs=";
+  vendorHash = "sha256-92lKUBkSx5Rvm1FfZLAd3LZS+TPAasRYOMFLTt/QzXc=";
 
   ldflags = [
     "-X main.version=${version}"
