From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud-upload-image: 1.4.0 -> 1.5.0
Date: Sun, 21 Jun 2026 20:16:48 +0000
Message-ID: <534023.patch.5bcd2623a56c@nixpkgs.nixlore.dev>
In-Reply-To: <534023@nixpkgs.nixlore.dev>
References: <534023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534023/commits/5bcd2623a56cd2e139073366f00f93d5505b9356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcloud-upload-image/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
index 85892457a77c..52eadd8fae72 100644
--- a/pkgs/by-name/hc/hcloud-upload-image/package.nix
+++ b/pkgs/by-name/hc/hcloud-upload-image/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "hcloud-upload-image";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "apricote";
     repo = "hcloud-upload-image";
     tag = "v${version}";
-    hash = "sha256-3ToqN7Fu1YzmGMnv1ZNRutYGMZ0fAKSIvyJEes+S3+Q=";
+    hash = "sha256-l2LFx1f7X4t8yELWqryJgLW8Mr5Wey9AbI2wCpA2GJ0=";
   };
 
-  vendorHash = "sha256-IDtrD2P4lPl2q4Hu4fEQEjopE43CQ5xkFZQWOEvuR2U=";
+  vendorHash = "sha256-hKsyweWmLZ0zH8VRX//YWYszbdmwrH5LCHn/SKeDbuk=";
 
   ldflags = [
     "-s"
