From: "glevy" <glevy@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.joserfc: 1.6.1 -> 1.6.9
Date: Fri, 08 May 2026 09:31:35 +0000
Message-ID: <517993.patch.75f331ec360b@nixpkgs.nixlore.dev>
In-Reply-To: <517993@nixpkgs.nixlore.dev>
References: <517993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517993/commits/75f331ec360b55cb4793836ff1ded77b58fcd98c
X-GitHub-Login: levyguillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog : https://github.com/authlib/joserfc/compare/1.6.1...1.6.9
---
 pkgs/development/python-modules/joserfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/joserfc/default.nix b/pkgs/development/python-modules/joserfc/default.nix
index 16fd842083c6..89874d9e571e 100644
--- a/pkgs/development/python-modules/joserfc/default.nix
+++ b/pkgs/development/python-modules/joserfc/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "joserfc";
-  version = "1.6.1";
+  version = "1.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authlib";
     repo = "joserfc";
     tag = version;
-    hash = "sha256-druh7ybcQBjTxUFMVLUwknw/aa/fyrUdS4ftS/ftYeA=";
+    hash = "sha256-Ge1r34GVmpJ9h5GtRkPd0mkV7HuLf7D31ikuPAnpkuY=";
   };
 
   build-system = [ setuptools ];
