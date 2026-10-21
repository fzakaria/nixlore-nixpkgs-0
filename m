From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-bsblan: 6.1.9 -> 6.1.11
Date: Wed, 21 Oct 2026 21:00:49 +0000
Message-ID: <577014.patch.3e4f006fb993@nixpkgs.nixlore.dev>
In-Reply-To: <577014@nixpkgs.nixlore.dev>
References: <577014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577014/commits/3e4f006fb9936dcd782d62f017482e52dcf50bc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/liudger/python-bsblan/compare/v6.1.9...v6.1.11

Changelog: https://github.com/liudger/python-bsblan/releases/tag/v6.1.11
---
 pkgs/development/python-modules/python-bsblan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
index 0e1142e75175..0599f5356dc8 100644
--- a/pkgs/development/python-modules/python-bsblan/default.nix
+++ b/pkgs/development/python-modules/python-bsblan/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-bsblan";
-  version = "6.1.9";
+  version = "6.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "liudger";
     repo = "python-bsblan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qJm+TNdPkeE+An9VI338i/Wwvb7zCnVRcYG6ooe+kNA=";
+    hash = "sha256-1z9MLSBVmu2v6NfpYOSCLptmXLU7DvEdGms3Q7lou9w=";
   };
 
   postPatch = ''
