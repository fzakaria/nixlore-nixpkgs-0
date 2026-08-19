From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ory: 1.3.1 -> 1.3.3
Date: Wed, 19 Aug 2026 20:40:10 +0000
Message-ID: <554466.patch.147fc31dd604@nixpkgs.nixlore.dev>
In-Reply-To: <554466@nixpkgs.nixlore.dev>
References: <554466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554466/commits/147fc31dd60479b3880da01401c43971f0a79925
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/ory/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
index c2822b87fd1d..8d7837069c20 100644
--- a/pkgs/by-name/or/ory/package.nix
+++ b/pkgs/by-name/or/ory/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ory";
-  version = "1.3.1";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "ory";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MhqUg0rQigCfvbFEGrm+mBsO8ARDCxQztzK+05/4cvc=";
+    hash = "sha256-+Q+5HYb+Bi/mc9rt44FsxPojaiee7P1VbQYFq9QFI34=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
     "sqlite"
   ];
 
-  vendorHash = "sha256-CbiFE/kq0w8lFJKlJt3e/ONv3ucLYHec6dWoqAJ3yuk=";
+  vendorHash = "sha256-LeCZqTABbYEU4l0XOEgXXkkgIlLB0OjLw763sEbXaQM=";
   postInstall = ''
     mv $out/bin/cli $out/bin/ory
   ''
