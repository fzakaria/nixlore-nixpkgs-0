From: "programmerlexi" <lexi@reyer.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spotipyfree: 1.5.0 -> 1.5.1
Date: Wed, 20 May 2026 05:58:32 +0000
Message-ID: <522148.patch.6294aa92a579@nixpkgs.nixlore.dev>
In-Reply-To: <522148@nixpkgs.nixlore.dev>
References: <522148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522148/commits/6294aa92a579638da805e4a2beb5965dc4b647fe
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotipyfree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotipyfree/default.nix b/pkgs/development/python-modules/spotipyfree/default.nix
index 11a0aec1df39..2443e9f3dccc 100644
--- a/pkgs/development/python-modules/spotipyfree/default.nix
+++ b/pkgs/development/python-modules/spotipyfree/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spotipyfree";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-MwqdvhpMWjGlH8mB2yGUWPghNLllUcbZ6jZjpftpYRk=";
+    hash = "sha256-kT9k6t46hNqueedbjxJ3CWM+8rLUltOANs8bmq2eu18=";
   };
 
   build-system = [ setuptools ];
