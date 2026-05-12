From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidfuzz-capi: 1.0.5 -> .1.0.2
Date: Tue, 12 May 2026 13:24:12 +0000
Message-ID: <519424.patch.6c882668d719@nixpkgs.nixlore.dev>
In-Reply-To: <519424@nixpkgs.nixlore.dev>
References: <519424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519424/commits/6c882668d71923d923121317d8d9752be5a8a4ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz-capi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz-capi/default.nix b/pkgs/development/python-modules/rapidfuzz-capi/default.nix
index 22102e4695d5..eb050a0cf653 100644
--- a/pkgs/development/python-modules/rapidfuzz-capi/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz-capi/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz-capi";
-  version = "1.0.5";
+  version = ".1.0.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
     repo = "rapidfuzz_capi";
     rev = "v${version}";
-    hash = "sha256-0IvJl2JU/k1WbGPWRoucVGbVsEFNPHZT1ozEQAKQnPk=";
+    hash = "sha256-9PibmRPbg7G4vT9ux0l3/2lYpVJj9WUIks6K65fk9Yg=";
   };
 
   # upstream has no tests
