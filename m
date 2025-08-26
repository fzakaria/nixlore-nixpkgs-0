From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wikitextparser: 0.56.2 -> 0.56.4
Date: Tue, 26 Aug 2025 14:31:19 +0000
Message-ID: <437130.patch.9ccc3c9a10c2@nixpkgs.nixlore.dev>
In-Reply-To: <437130@nixpkgs.nixlore.dev>
References: <437130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437130/commits/9ccc3c9a10c2a1a72438c2c843ea67b6d13dad78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wikitextparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wikitextparser/default.nix b/pkgs/development/python-modules/wikitextparser/default.nix
index 1b5fe1da7e3a..46b8dbefac7e 100644
--- a/pkgs/development/python-modules/wikitextparser/default.nix
+++ b/pkgs/development/python-modules/wikitextparser/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "wikitextparser";
-  version = "0.56.2";
+  version = "0.56.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "5j9";
     repo = "wikitextparser";
     rev = "v${version}";
-    hash = "sha256-g0Hvxw8evmCebM2joGT7XMnakVjDG74VJmZhlvUiQMU=";
+    hash = "sha256-xg2cWhfJXS7zUuzXPslFTZz6mY/Pvl2F2b7HNWV2c3I=";
   };
 
   nativeBuildInputs = [ setuptools ];
