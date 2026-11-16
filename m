From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] usblog: 0.2.0 -> 0.3.0
Date: Mon, 16 Nov 2026 14:54:28 +0000
Message-ID: <589054.patch.ef1faefc3c21@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/ef1faefc3c213323dfaee9ff1e85b675befad282
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inradii/usblog/compare/0.2.0...0.3.0

Changelog: https://github.com/inradii/usblog/releases/tag/0.3.0
---
 pkgs/by-name/us/usblog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usblog/package.nix b/pkgs/by-name/us/usblog/package.nix
index 9c0e1ae35a3f..6b49ca312818 100644
--- a/pkgs/by-name/us/usblog/package.nix
+++ b/pkgs/by-name/us/usblog/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usblog";
-  version = "0.2.0";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "inradii";
     repo = "usblog";
     tag = finalAttrs.version;
-    hash = "sha256-86OiIfSy+KVD96OKEk2CrQCGWrrhqnIeUeSDP/I9OBA=";
+    hash = "sha256-Ddkd6ViHrtmAwtUuhKBF3kNAARYS4935LqfkZhoeQP8=";
   };
 
-  cargoHash = "sha256-JhH+BrHqFtMWXvRtMau+YyAj0N7hZfUfc3eZa9DHM5s=";
+  cargoHash = "sha256-OwGCNo+lWM+YObyNu04Q36fKHYmwCcsd7I3nlg0eDU8=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
