From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopenweathermap: 0.3.0 -> 0.3.1
Date: Sun, 15 Nov 2026 20:03:26 +0000
Message-ID: <588721.patch.2444dd12c0dc@nixpkgs.nixlore.dev>
In-Reply-To: <588721@nixpkgs.nixlore.dev>
References: <588721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588721/commits/2444dd12c0dc5e431b82b1b760c138a3ea40f1df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenweathermap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenweathermap/default.nix b/pkgs/development/python-modules/pyopenweathermap/default.nix
index ca00b846edb8..5ed1535a799f 100644
--- a/pkgs/development/python-modules/pyopenweathermap/default.nix
+++ b/pkgs/development/python-modules/pyopenweathermap/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyopenweathermap";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "freekode";
     repo = "pyopenweathermap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RdzIfiCFMPmaX6tV66JGDELzaHDIYoZBsMKlEfjZWoI=";
+    hash = "sha256-+mfGX9ZsB/NnTE9ChOeM7a7ms4KbxaaqEIJ6SucyrTo=";
   };
 
   build-system = [ poetry-core ];
