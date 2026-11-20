From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketbase: 0.39.11 -> 0.42.3
Date: Fri, 20 Nov 2026 16:07:51 +0000
Message-ID: <590899.patch.9e93be4abe37@nixpkgs.nixlore.dev>
In-Reply-To: <590899@nixpkgs.nixlore.dev>
References: <590899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590899/commits/9e93be4abe37a4053d9e63e0760930fe9368ad0a
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ganigeorgiev.com/pocketbase/pocketbase/files/CHANGELOG.md?rev=refs%2Ftags%2Fv0.42.3
---
 pkgs/by-name/po/pocketbase/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocketbase/package.nix b/pkgs/by-name/po/pocketbase/package.nix
index 209b3d49fe61..ebee34289f3c 100644
--- a/pkgs/by-name/po/pocketbase/package.nix
+++ b/pkgs/by-name/po/pocketbase/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "pocketbase";
-  version = "0.39.11";
+  version = "0.42.3";
 
   src = fetchgit {
     url = "https://ganigeorgiev.com/git/pocketbase/pocketbase";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HpnjEP7FCIIBTazrW8Lx6S/ez0W7NbYfvogbLCRmnZQ=";
+    hash = "sha256-2JAp5SXRjQf5ERYwtKUOqVHtrwIaNu7+0TNe0PLc/TI=";
   };
 
-  vendorHash = "sha256-7EZ9Z4ct1hfSHS2hZ+gVEwNk0i39YKHM2wE8thhADkU=";
+  vendorHash = "sha256-kpabcSXJQTAMzGYqVrQZIlrC44WUtuoKHGnLjShkRTQ=";
 
   # This is the released subpackage from upstream repo
   subPackages = [ "examples/base" ];
