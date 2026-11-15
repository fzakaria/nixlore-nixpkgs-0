From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] search-vulns: 1.2.5 -> 1.2.7
Date: Sun, 15 Nov 2026 00:02:18 +0000
Message-ID: <588405.patch.9a5d5de93d83@nixpkgs.nixlore.dev>
In-Reply-To: <588405@nixpkgs.nixlore.dev>
References: <588405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588405/commits/9a5d5de93d83731bac42dee8db5132eba194855b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ra1nb0rn/search_vulns/blob/v1.2.7/CHANGELOG.md
---
 pkgs/by-name/se/search-vulns/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/search-vulns/package.nix b/pkgs/by-name/se/search-vulns/package.nix
index 7a92b2bf6e87..7a59a4f5c27a 100644
--- a/pkgs/by-name/se/search-vulns/package.nix
+++ b/pkgs/by-name/se/search-vulns/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "search-vulns";
-  version = "1.2.5";
+  version = "1.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ra1nb0rn";
     repo = "search_vulns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3sulN19ZmuG5M8++V3GvZJx4lFf/Wi1ZI7siJ8YCtkw=";
+    hash = "sha256-WEwVMJFnPUB+8HJTdXI911KsIkicyK9nGS3+J8Y3wls=";
     fetchSubmodules = true;
   };
 
@@ -26,6 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     aiolimiter
     cpe-search
     cvss
+    ijson
     pydantic
     requests
     tqdm
@@ -52,6 +53,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ];
     mariadb = [ mariadb ];
     web = [
+      apiflask
       flask
       gevent
       gunicorn
