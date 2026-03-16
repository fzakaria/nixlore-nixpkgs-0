From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pychromecast: 14.0.9 -> 14.0.10
Date: Mon, 16 Mar 2026 15:11:24 +0000
Message-ID: <500423.patch.57b0f1c5dccd@nixpkgs.nixlore.dev>
In-Reply-To: <500423@nixpkgs.nixlore.dev>
References: <500423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500423/commits/57b0f1c5dccd4e38182a8ab804872041351a7dbe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/pychromecast/compare/14.0.9...14.0.10

Changelog: https://github.com/home-assistant-libs/pychromecast/releases/tag/14.0.10
---
 pkgs/development/python-modules/pychromecast/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index f9f8bb47b0bd..13876af9da69 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -10,20 +10,20 @@
 
 buildPythonPackage rec {
   pname = "pychromecast";
-  version = "14.0.9";
+  version = "14.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "pychromecast";
     tag = version;
-    hash = "sha256-SpoVgXJV/9SVAcZXfeqpB3jkt9UUWcY9NBDGeIFhh4w=";
+    hash = "sha256-m9rucHSiApT0Xqkf4sjVRehcGGgvbaoGgbT/s3SLxKI=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-       --replace-fail "setuptools>=65.6,<81.0" setuptools \
-       --replace-fail "wheel>=0.37.1,<0.46.0" wheel
+       --replace-fail "setuptools>=65.6,<83.0" setuptools \
+       --replace-fail "wheel>=0.37.1,<0.47.0" wheel
   '';
 
   build-system = [ setuptools ];
