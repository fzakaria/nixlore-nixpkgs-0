From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonobuoy: 0.57.5 -> 0.57.6
Date: Thu, 10 Dec 2026 05:15:52 +0000
Message-ID: <600165.patch.9f1fba447404@nixpkgs.nixlore.dev>
In-Reply-To: <600165@nixpkgs.nixlore.dev>
References: <600165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600165/commits/9f1fba447404a367bc4921abdc0fcd1e6cf48ad1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonobuoy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonobuoy/package.nix b/pkgs/by-name/so/sonobuoy/package.nix
index 906b208f42de..731d793f720d 100644
--- a/pkgs/by-name/so/sonobuoy/package.nix
+++ b/pkgs/by-name/so/sonobuoy/package.nix
@@ -9,11 +9,11 @@
 # SHA of ${finalAttrs.version} for the tool's help output. Unfortunately this is needed in build flags.
 # The update script can update this automatically, the comment is used to find the line.
 let
-  rev = "310c51d9874a4d10d021ec8a19f8b42292ec0bfc"; # update-commit-sha
+  rev = "1d3826dfb583f54373aafa9ad0fbb2bc1839960e"; # update-commit-sha
 in
 buildGoModule (finalAttrs: {
   pname = "sonobuoy";
-  version = "0.57.5"; # Do not forget to update `rev` above
+  version = "0.57.6"; # Do not forget to update `rev` above
 
   ldflags =
     let
@@ -30,10 +30,10 @@ buildGoModule (finalAttrs: {
     owner = "vmware-tanzu";
     repo = "sonobuoy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yd2a4FeWpONn/SQ1UEVN6f1RwgOT4Sbs6rSYDAuTqCU=";
+    hash = "sha256-tptwC/yt2FSVTn/UbTFgF3eimHksn0cIbXL3QUUoW7I=";
   };
 
-  vendorHash = "sha256-saReHf6oYu1IydP0qNEuFCtrqHDsHoHlPJpo9kSIEiQ=";
+  vendorHash = "sha256-CbQ7fZAGFN+2mL1lSJNmy0rv5OcZryzo0StOKXu3mgY=";
 
   subPackages = [ "." ];
 
