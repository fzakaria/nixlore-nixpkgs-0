From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.slowapi: 0.1.9 -> 0.1.10
Date: Mon, 15 Jun 2026 04:12:30 +0000
Message-ID: <531868.patch.32806179bd89@nixpkgs.nixlore.dev>
In-Reply-To: <531868@nixpkgs.nixlore.dev>
References: <531868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531868/commits/32806179bd89c120dde0a1d3d39cf013b21e4e87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slowapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slowapi/default.nix b/pkgs/development/python-modules/slowapi/default.nix
index bf4412ff471a..aaff6c495eb6 100644
--- a/pkgs/development/python-modules/slowapi/default.nix
+++ b/pkgs/development/python-modules/slowapi/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "slowapi";
-  version = "0.1.9";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "laurentS";
     repo = "slowapi";
     tag = "v${version}";
-    hash = "sha256-R/Mr+Qv22AN7HCDGmAUVh4efU8z4gMIyhC0AuKmxgdE=";
+    hash = "sha256-YNL/xfs8fmkAGagMhqJX3tXoltjHznZjUrF/a2RWCDs=";
   };
 
   nativeBuildInputs = [ poetry-core ];
