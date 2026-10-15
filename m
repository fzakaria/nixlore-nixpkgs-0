From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pvo: 3.0.0 -> 4.0.0
Date: Thu, 15 Oct 2026 08:10:51 +0000
Message-ID: <574351.patch.4093c36e7493@nixpkgs.nixlore.dev>
In-Reply-To: <574351@nixpkgs.nixlore.dev>
References: <574351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574351/commits/4093c36e7493d78b5c313059cbbfe78633c5fe3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-pvoutput/compare/v3.0.0...v4.0.0

Changelog: https://github.com/frenck/python-pvoutput/releases/tag/v4.0.0
---
 pkgs/development/python-modules/pvo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pvo/default.nix b/pkgs/development/python-modules/pvo/default.nix
index abb2eb95be65..94625ce80461 100644
--- a/pkgs/development/python-modules/pvo/default.nix
+++ b/pkgs/development/python-modules/pvo/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pvo";
-  version = "3.0.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-pvoutput";
     tag = "v${version}";
-    hash = "sha256-qCODRfE+fM3Cwgz8sOUTJ8AXQSlr3I4Q0I+gJmMaDjM=";
+    hash = "sha256-eRk6lWeVga23G+eyiyKIww9R7hYJ+AYlcmXms+nwq5M=";
   };
 
   postPatch = ''
