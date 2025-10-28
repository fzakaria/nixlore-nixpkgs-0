From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.proton-core: 0.4.0 -> 0.7.0
Date: Tue, 28 Oct 2025 22:13:13 +0000
Message-ID: <456599.patch.6345941c3bf6@nixpkgs.nixlore.dev>
In-Reply-To: <456599@nixpkgs.nixlore.dev>
References: <456599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456599/commits/6345941c3bf699b0b921911a9968e3f5058693e4
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the package to the latest version.
---
 pkgs/development/python-modules/proton-core/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
index b0f67a37c87d..ac38a66dfddf 100644
--- a/pkgs/development/python-modules/proton-core/default.nix
+++ b/pkgs/development/python-modules/proton-core/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "proton-core";
-  version = "0.4.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-core";
     tag = "v${version}";
-    hash = "sha256-EZsPw2kPgY42MQxrXt7yAtCNSmSNN5AYxx7SllwsbvA=";
+    hash = "sha256-ZT/LkppzeEDGs9aOCx561fA1EgAShPCnMs8c05mgF0k=";
   };
 
   build-system = [ setuptools ];
@@ -58,6 +58,7 @@ buildPythonPackage rec {
     # No working transports found
     "test_auto_works_on_prod"
     "test_ping"
+    "test_raw_ping"
     "test_successful"
     "test_without_pinning"
     # Failed assertions
