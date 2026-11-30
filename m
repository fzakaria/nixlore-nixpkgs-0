From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611291 -> 0.1.202611301
Date: Mon, 30 Nov 2026 07:25:40 +0000
Message-ID: <595436.patch.0224c1b53e3e@nixpkgs.nixlore.dev>
In-Reply-To: <595436@nixpkgs.nixlore.dev>
References: <595436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595436/commits/0224c1b53e3e5caa4d790b157214c4e74b6d8664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611291...v0.1.202611301

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611301
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index f8cca444b592..25ec4e6cbe29 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611291";
+  version = "0.1.202611301";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9yA2rryrDDxKLZdomUxwtyF/3YLNq1T0MiBk+Ci4JlI=";
+    hash = "sha256-63NttNDICUD/ZVKEUajkekfCnvuBbOsxIiUVTTWoZmw=";
   };
 
   __darwinAllowLocalNetworking = true;
