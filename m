From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argo-workflows: 4.0.5 -> 4.1.6
Date: Tue, 17 Nov 2026 04:16:59 +0000
Message-ID: <589310.patch.9c1be67b4a86@nixpkgs.nixlore.dev>
In-Reply-To: <589310@nixpkgs.nixlore.dev>
References: <589310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589310/commits/9c1be67b4a864ac895f861e552e9196474c89c10
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-workflows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index 2a206fe6fb9b..5ee7f1213e3d 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "argo-workflows";
-  version = "4.0.5";
+  version = "4.1.6";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-workflows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UmkUFuYFeuyqgdf/ByZkkulkVRregp53bvcyyEKgZQo=";
+    hash = "sha256-HBWtjVJ3aPvus1luNRProRz7lWcDNg0nOsRH31COAJE=";
   };
 
-  vendorHash = "sha256-UTBM1zd+HrC5bUadn0VSsO52HhqdPGzZwipQv7WOrNU=";
+  vendorHash = "sha256-omXobtLJIQWolpt8KwkBg3F0jqP2ntLOht6MaTdgC3Y=";
 
   doCheck = false;
 
