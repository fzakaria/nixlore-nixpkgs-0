From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inline-snapshot: 0.32.4 -> 0.32.5
Date: Sat, 14 Mar 2026 18:19:00 +0000
Message-ID: <499881.patch.05587777744e@nixpkgs.nixlore.dev>
In-Reply-To: <499881@nixpkgs.nixlore.dev>
References: <499881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499881/commits/05587777744e224ad956b07a6c908cda70e79f61
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/15r10nk/inline-snapshot/releases/tag/0.32.5

See the discussion at:
https://github.com/NixOS/nixpkgs/pull/499597#issuecomment-4058165175
---
 pkgs/development/python-modules/inline-snapshot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 46f99b114f72..e7b40504dfbb 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "inline-snapshot";
-  version = "0.32.4";
+  version = "0.32.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "15r10nk";
     repo = "inline-snapshot";
     tag = version;
-    hash = "sha256-OuFSzrNOovQcXlZoqQFX19pNXXgRGPrLf9os12n4KfU=";
+    hash = "sha256-xnooMIm0UiNOWrZ4JZwbpFzliGsTF7b1DAXi1fxMb30=";
   };
 
   build-system = [ hatchling ];
