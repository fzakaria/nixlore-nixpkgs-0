From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soxr: 1.0.0 -> 1.1.0
Date: Sun, 03 May 2026 11:59:35 +0000
Message-ID: <516086.patch.e8ab5cf41f2e@nixpkgs.nixlore.dev>
In-Reply-To: <516086@nixpkgs.nixlore.dev>
References: <516086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516086/commits/e8ab5cf41f2e966fd717050012f0ce2281bde244
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dofuuz/python-soxr/releases/tag/v1.1.0
---
 pkgs/development/python-modules/soxr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soxr/default.nix b/pkgs/development/python-modules/soxr/default.nix
index 17973333df6b..d4343e3bfa5a 100644
--- a/pkgs/development/python-modules/soxr/default.nix
+++ b/pkgs/development/python-modules/soxr/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "soxr";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dofuuz";
     repo = "python-soxr";
     tag = "v${version}";
-    hash = "sha256-8NVQD1LamIRe77bKEs8YqHXeXifdMJpQUedmeiBRHSI=";
+    hash = "sha256-XdSInR0ogbcku6yvMkGEEIxu2nlqa0mffBtd+ifvzoU=";
   };
 
   patches = [ ./cmake-nanobind.patch ];
