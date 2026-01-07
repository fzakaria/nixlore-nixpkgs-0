From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.bellows: 0.48.2 -> 0.49.0
Date: Wed, 07 Jan 2026 11:50:29 +0000
Message-ID: <477715.patch.fc363f624e53@nixpkgs.nixlore.dev>
In-Reply-To: <477715@nixpkgs.nixlore.dev>
References: <477715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477715/commits/fc363f624e53bfb17851f50f668cfed4201f9228
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/bellows/compare/0.48.2...0.49.0

Changelog: https://github.com/zigpy/bellows/releases/tag/0.49.0
---
 pkgs/development/python-modules/bellows/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bellows/default.nix b/pkgs/development/python-modules/bellows/default.nix
index 076bfe9388a8..d5ea3c88bdc2 100644
--- a/pkgs/development/python-modules/bellows/default.nix
+++ b/pkgs/development/python-modules/bellows/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "bellows";
-  version = "0.48.2";
+  version = "0.49.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "bellows";
     tag = version;
-    hash = "sha256-igv/F65oZKYj8hd9KCYlbz6Yf9Ny1lnW4yFs0XT4waQ=";
+    hash = "sha256-haWej3ZcUPd9Rpqf2PH8r0useylnLDaPiSctrwLz71Q=";
   };
 
   postPatch = ''
