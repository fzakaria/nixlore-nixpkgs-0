From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.rich-toolkit: 0.20.1 -> 0.20.6
Date: Tue, 17 Nov 2026 09:42:58 +0000
Message-ID: <589427.patch.76330964adbf@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/76330964adbff9828835a5007c5e98d3be47da3c
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/patrick91/rich-toolkit/blob/0.20.6/CHANGELOG.md
---
 pkgs/development/python-modules/rich-toolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rich-toolkit/default.nix b/pkgs/development/python-modules/rich-toolkit/default.nix
index dfb682351eef..9de5f9ec665d 100644
--- a/pkgs/development/python-modules/rich-toolkit/default.nix
+++ b/pkgs/development/python-modules/rich-toolkit/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rich-toolkit";
-  version = "0.20.1";
+  version = "0.20.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick91";
     repo = "rich-toolkit";
     tag = finalAttrs.version;
-    hash = "sha256-XYSksCMCCxO6wzsEEJ6X340iT32hU5n/EikKLZ2m7A0=";
+    hash = "sha256-2y8K/LGQYwvRbMTil8aWG24rgqvdVSyMVzryR5JRz1I=";
   };
 
   postPatch = ''
