From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.banks: 2.3.0 -> 2.4.0
Date: Sun, 08 Feb 2026 20:16:07 +0000
Message-ID: <488443.patch.0cfa328921d6@nixpkgs.nixlore.dev>
In-Reply-To: <488443@nixpkgs.nixlore.dev>
References: <488443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488443/commits/0cfa328921d6d82142ab8e9f6dfed3ca07505410
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/masci/banks/releases/tag/v2.4.0
---
 pkgs/development/python-modules/banks/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/banks/default.nix b/pkgs/development/python-modules/banks/default.nix
index 213b90d4e75d..120e26ceda35 100644
--- a/pkgs/development/python-modules/banks/default.nix
+++ b/pkgs/development/python-modules/banks/default.nix
@@ -5,6 +5,7 @@
   deprecated,
   eval-type-backport,
   fetchFromGitHub,
+  filetype,
   griffe,
   hatchling,
   jinja2,
@@ -18,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "banks";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "masci";
     repo = "banks";
     tag = "v${version}";
-    hash = "sha256-6+BQS9srj2VT2XcGe9g5Ios6g/vk3GcOXgCWEKq6YHI=";
+    hash = "sha256-rIN90R/olhBvOUlgh9KUV/1MxO814g561gTJam98Ny0=";
   };
 
   SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   dependencies = [
     deprecated
     eval-type-backport
+    filetype
     griffe
     jinja2
     platformdirs
