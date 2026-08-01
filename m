From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] user-scanner: 1.4.1 -> 1.4.2
Date: Sat, 01 Aug 2026 17:32:39 +0000
Message-ID: <548145.patch.a513c7d5e4ff@nixpkgs.nixlore.dev>
In-Reply-To: <548145@nixpkgs.nixlore.dev>
References: <548145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548145/commits/a513c7d5e4ff5a902fc8648f654db7b77e2ff256
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kaifcodec/user-scanner/releases/tag/v1.4.2
---
 pkgs/by-name/us/user-scanner/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/user-scanner/package.nix b/pkgs/by-name/us/user-scanner/package.nix
index c29183fae954..803d68a05072 100644
--- a/pkgs/by-name/us/user-scanner/package.nix
+++ b/pkgs/by-name/us/user-scanner/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "user-scanner";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,13 +17,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "kaifcodec";
     repo = "user-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SDi13KGqWXgNXdgF5KOpqEcjwbuNv4PU5ahB5UdsbWQ=";
+    hash = "sha256-IQx8xZYfTBu6bqaaHK+xKH6+lfL7i4qDOW/khHP+va4=";
   };
 
   build-system = with python3Packages; [ flit-core ];
 
   dependencies = with python3Packages; [
     colorama
+    curl-cffi
     httpx
     socksio
   ];
