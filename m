From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-six: 1.17.0.20260724 -> 1.17.0.20261008
Date: Wed, 14 Oct 2026 23:49:29 +0000
Message-ID: <574194.patch.7cf20ce08ed7@nixpkgs.nixlore.dev>
In-Reply-To: <574194@nixpkgs.nixlore.dev>
References: <574194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574194/commits/7cf20ce08ed7147f6c4303178fe77c86b148581d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-six/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-six/default.nix b/pkgs/development/python-modules/types-six/default.nix
index 739b9cb65482..cb1798dbe02f 100644
--- a/pkgs/development/python-modules/types-six/default.nix
+++ b/pkgs/development/python-modules/types-six/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-six";
-  version = "1.17.0.20260724";
+  version = "1.17.0.20261008";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_six";
     inherit (finalAttrs) version;
-    hash = "sha256-16v6gtQOt9+7Y1bFsau03ch+CFRRWiE1Eua+mMXWvAI=";
+    hash = "sha256-eY0oKDNMSw2xYV1AIjzNjXn9Y+7HjLkgVsgpLBH4vfY=";
   };
 
   build-system = [ setuptools ];
