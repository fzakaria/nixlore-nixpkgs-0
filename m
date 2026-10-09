From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] az-pim-cli: 1.16.0 -> 1.18.0
Date: Fri, 09 Oct 2026 09:21:57 +0000
Message-ID: <572068.patch.8a2f05e95429@nixpkgs.nixlore.dev>
In-Reply-To: <572068@nixpkgs.nixlore.dev>
References: <572068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572068/commits/8a2f05e95429b009d9ba44a1c381bce289e781a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/az-pim-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
index c094530e5fd3..dcc9e413e7ac 100644
--- a/pkgs/by-name/az/az-pim-cli/package.nix
+++ b/pkgs/by-name/az/az-pim-cli/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "az-pim-cli";
-  version = "1.16.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "netr0m";
     repo = "az-pim-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CQS3Grw30nmMpjys/RhGF59rvK8joNUG13f+VEkKTjU=";
+    hash = "sha256-skFmB2ms0sruEiQ9bTXvOqNrFQgWoc0ZbbF+Zsdbhg0=";
   };
 
   patches = [
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     ./version-build-info.patch
   ];
 
-  vendorHash = "sha256-+CV4Cbpgcp9zjBo9f8UjrOvp7hrEUS+r+lGVJ/uGdes=";
+  vendorHash = "sha256-Hauq5AGWpKRtuHspyzfl7Gz5GUJmBRZ/ndH4dIWSOM8=";
 
   nativeBuildInputs = [
     installShellFiles
