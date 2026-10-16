From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pvextractor: 0.4 -> 0.5
Date: Fri, 16 Oct 2026 10:55:20 +0000
Message-ID: <574797.patch.064b437fe135@nixpkgs.nixlore.dev>
In-Reply-To: <574797@nixpkgs.nixlore.dev>
References: <574797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574797/commits/064b437fe1359d3d2121d456e0924ca67e59e6a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pvextractor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pvextractor/default.nix b/pkgs/development/python-modules/pvextractor/default.nix
index 7dd38332cfeb..d2a2cc7f2e2c 100644
--- a/pkgs/development/python-modules/pvextractor/default.nix
+++ b/pkgs/development/python-modules/pvextractor/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pvextractor";
-  version = "0.4";
+  version = "0.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "radio-astro-tools";
     repo = "pvextractor";
     tag = "v${version}";
-    hash = "sha256-TjwoTtoGWU6C6HdFuS+gJj69PUnfchPHs7UjFqwftVQ=";
+    hash = "sha256-jhzu1PDLNWel1/s/Y+5h0mIIXV1DpQC7NV4kawG0dRU=";
   };
 
   buildInputs = [ pyqt-builder ];
