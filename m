From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.pytest-skip-slow: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:05 +0000
Message-ID: <591501.patch.6122a4bafc92@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/6122a4bafc927ec33e87136eea6d82e9632980ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-skip-slow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-skip-slow/default.nix b/pkgs/development/python-modules/pytest-skip-slow/default.nix
index 96293165f5ec..3baa9443bcee 100644
--- a/pkgs/development/python-modules/pytest-skip-slow/default.nix
+++ b/pkgs/development/python-modules/pytest-skip-slow/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   pytest,
   pytestCheckHook,
   nix-update-script,
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-6S41EjP8o9MRl7XMDF/P4MrTh6AMaQ9HsPDTm345NbA=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   buildInputs = [ pytest ];
 
