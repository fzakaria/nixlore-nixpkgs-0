From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zigpy-cli: 1.2.1 -> 2.0.0
Date: Wed, 26 Aug 2026 21:56:30 +0000
Message-ID: <556840.patch.cdbc64e0ba0f@nixpkgs.nixlore.dev>
In-Reply-To: <556840@nixpkgs.nixlore.dev>
References: <556840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556840/commits/cdbc64e0ba0f3aa66c6c73f80058f8e977308646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy-cli/compare/v1.2.1...v2.0.0

Changelog: https://github.com/zigpy/zigpy-cli/releases/tag/v2.0.0
---
 pkgs/by-name/zi/zigpy-cli/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zigpy-cli/package.nix b/pkgs/by-name/zi/zigpy-cli/package.nix
index c6cd32f05f2c..e1e983d0be2e 100644
--- a/pkgs/by-name/zi/zigpy-cli/package.nix
+++ b/pkgs/by-name/zi/zigpy-cli/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "zigpy-cli";
-  version = "1.2.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vY6mv5R7A4kVg4Z4nWdm5hgQv6fewyIbOrvhDUuiXa0=";
+    hash = "sha256-fgIxBHJMhyjz0N1NF5iPyI8m/OZlb40kz4bnKqCZnX0=";
   };
 
   postPatch = ''
@@ -34,7 +34,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     zigpy
     zigpy-deconz
     zigpy-xbee
-    zigpy-zboss
     zigpy-zigate
     zigpy-znp
   ];
