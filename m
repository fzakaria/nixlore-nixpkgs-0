From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansicolor: 0.3.2 -> 0.3.3
Date: Tue, 03 Feb 2026 20:40:26 +0000
Message-ID: <486673.patch.e90067a2574e@nixpkgs.nixlore.dev>
In-Reply-To: <486673@nixpkgs.nixlore.dev>
References: <486673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486673/commits/e90067a2574ec4a04f788506b978b42ad72961bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansicolor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansicolor/default.nix b/pkgs/development/python-modules/ansicolor/default.nix
index ad336b5d96a4..f903e2051c0b 100644
--- a/pkgs/development/python-modules/ansicolor/default.nix
+++ b/pkgs/development/python-modules/ansicolor/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ansicolor";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "numerodix";
     repo = "ansicolor";
     tag = version;
-    hash = "sha256-a/BAU42AfMR8C94GwmrLkvSvolFEjV0LbDypvS9UuOA=";
+    hash = "sha256-ndChpcHjsGWmlw0uvPF0RvRvi99b3cnajHRXudmQXBw=";
   };
 
   build-system = [ setuptools ];
