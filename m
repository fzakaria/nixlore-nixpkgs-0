From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xe-guest-utilities: 10.0.0 -> 10.0.1
Date: Thu, 18 Jun 2026 12:41:40 +0000
Message-ID: <532965.patch.5b6d51b56d4c@nixpkgs.nixlore.dev>
In-Reply-To: <532965@nixpkgs.nixlore.dev>
References: <532965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532965/commits/5b6d51b56d4cf2924f49fd9d4ac4cb4010c64417
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xe-guest-utilities/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xe-guest-utilities/package.nix b/pkgs/by-name/xe/xe-guest-utilities/package.nix
index 34090fe878b0..4745a76d02e6 100644
--- a/pkgs/by-name/xe/xe-guest-utilities/package.nix
+++ b/pkgs/by-name/xe/xe-guest-utilities/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "xe-guest-utilities";
-  version = "10.0.0";
+  version = "10.0.1";
 
   src = fetchFromGitHub {
     owner = "xenserver";
     repo = "xe-guest-utilities";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U4s2g5hB0vQ4cI58/GtFbWpWgP4I+GZ/OLYI55Sw4wI=";
+    hash = "sha256-KUcsCk5ll+fjLS3HORHB6lirFMgGSNZBorgNPUFKW9Y=";
   };
 
   nativeBuildInputs = [
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
 
   deleteVendor = true;
-  vendorHash = "sha256-X/BI+ZhoqCGCmJfccyEBVgZc70aRTp3rL5j+rBWG5fE=";
+  vendorHash = "sha256-YhgCs5iYvY34EWh/bl47Dr3Nrfi55QK4T7i47C77B9w=";
 
   postPatch = ''
     substituteInPlace mk/xen-vcpu-hotplug.rules \
