From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lgogdownloader: 3.20 -> 3.21
Date: Tue, 01 Dec 2026 22:38:17 +0000
Message-ID: <596315.patch.205881669ad5@nixpkgs.nixlore.dev>
In-Reply-To: <596315@nixpkgs.nixlore.dev>
References: <596315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596315/commits/205881669ad59e79df6315b764fb9edb6f6d4eae
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Sude-/lgogdownloader/releases/tag/v3.21
Diff: https://github.com/Sude-/lgogdownloader/compare/v3.20...v3.21
---
 pkgs/by-name/lg/lgogdownloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index e3a7c276660d..7b6480cf521f 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lgogdownloader";
-  version = "3.20";
+  version = "3.21";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sude-";
     repo = "lgogdownloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4sok6SXGOLYe/2c/POb84fJ/D7X//TCnXj+1tOidIq0=";
+    hash = "sha256-WMD32aeucuUZ9GPYvb3u6brdkqOZgM1NqCy3sS9du3I=";
   };
 
   nativeBuildInputs = [
