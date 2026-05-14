From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud-upload-image: 1.3.0 -> 1.4.0
Date: Thu, 14 May 2026 22:06:42 +0000
Message-ID: <520223.patch.fc60a293a732@nixpkgs.nixlore.dev>
In-Reply-To: <520223@nixpkgs.nixlore.dev>
References: <520223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520223/commits/fc60a293a732b20b29ceaa59e37334c07007f2b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcloud-upload-image/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
index e38f5648bbb2..85892457a77c 100644
--- a/pkgs/by-name/hc/hcloud-upload-image/package.nix
+++ b/pkgs/by-name/hc/hcloud-upload-image/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "hcloud-upload-image";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "apricote";
     repo = "hcloud-upload-image";
     tag = "v${version}";
-    hash = "sha256-1u9tpzciYjB/EgBI81pg9w0kez7hHZON7+AHvfKW7k0=";
+    hash = "sha256-3ToqN7Fu1YzmGMnv1ZNRutYGMZ0fAKSIvyJEes+S3+Q=";
   };
 
-  vendorHash = "sha256-IdOAUBPg0CEuHd2rdc7jOlw0XtnAhr3PVPJbnFs2+x4=";
+  vendorHash = "sha256-IDtrD2P4lPl2q4Hu4fEQEjopE43CQ5xkFZQWOEvuR2U=";
 
   ldflags = [
     "-s"
