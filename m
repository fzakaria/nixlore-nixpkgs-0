From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fluss-api: 0.1.9.20 -> 0.2.0
Date: Sat, 04 Apr 2026 03:12:42 +0000
Message-ID: <506482.patch.93acef76fe3f@nixpkgs.nixlore.dev>
In-Reply-To: <506482@nixpkgs.nixlore.dev>
References: <506482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506482/commits/93acef76fe3f95d5bc030199809b5d40a298b5af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fluss-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fluss-api/default.nix b/pkgs/development/python-modules/fluss-api/default.nix
index 4187db636445..44e2c522a44f 100644
--- a/pkgs/development/python-modules/fluss-api/default.nix
+++ b/pkgs/development/python-modules/fluss-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fluss-api";
-  version = "0.1.9.20";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fluss";
     repo = "Fluss_Python_Library";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g5LZWlz8QZWUb6UFyY1wQIHqC2lCTpCsaWgrkPCoDOw=";
+    hash = "sha256-LD+boeDNWOm3KXZFIkLPvzIyngmFd6lOtIFsrn478wA=";
   };
 
   build-system = [ setuptools ];
