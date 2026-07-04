From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.pajgps-api: 0.3.1 -> 0.4.0
Date: Sat, 04 Jul 2026 22:49:51 +0000
Message-ID: <538525.patch.b50c0d300614@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/b50c0d30061437d0dc2171dbb4d824fb3fe7dd41
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/skipperro/pajgps-api/releases/tag/0.4.0
---
 pkgs/development/python-modules/pajgps-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pajgps-api/default.nix b/pkgs/development/python-modules/pajgps-api/default.nix
index 88acca389028..a3b2b2423fd7 100644
--- a/pkgs/development/python-modules/pajgps-api/default.nix
+++ b/pkgs/development/python-modules/pajgps-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pajgps-api";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skipperro";
     repo = "pajgps-api";
     tag = finalAttrs.version;
-    hash = "sha256-OJbWF5KcqyRud0Sfx7rME+mXIjiZQD9UxD3vpeV6RWY=";
+    hash = "sha256-7NVr75ss9vUjyn0Yz+bpZVdN4gDx4gvpdDV1bWLKOIQ=";
   };
 
   build-system = [ hatchling ];
