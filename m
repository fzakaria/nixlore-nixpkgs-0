From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.ukkonen: 1.0.1 -> 1.1.0
Date: Tue, 27 Jan 2026 10:46:30 +0000
Message-ID: <484337.patch.82fe97d3af05@nixpkgs.nixlore.dev>
In-Reply-To: <484337@nixpkgs.nixlore.dev>
References: <484337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484337/commits/82fe97d3af050cbf891b75c1cba3108d0f386cc5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asottile/ukkonen/compare/v1.0.1...v1.1.0
---
 pkgs/development/python-modules/ukkonen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ukkonen/default.nix b/pkgs/development/python-modules/ukkonen/default.nix
index 4de244797b59..a4b88fd70cf9 100644
--- a/pkgs/development/python-modules/ukkonen/default.nix
+++ b/pkgs/development/python-modules/ukkonen/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ukkonen";
-  version = "1.0.1";
+  version = "1.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "ukkonen";
     rev = "v${version}";
-    sha256 = "jG6VP/P5sadrdrmneH36/ExSld9blyMAAG963QS9+p0=";
+    sha256 = "sha256-vXyOLAiY92Df7g57quiSnOz8yhaIsm8MTB6Fbiv6axQ=";
   };
 
   nativeBuildInputs = [ cffi ];
