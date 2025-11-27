From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osc: add missing ruamel-yaml dependency
Date: Thu, 27 Nov 2025 16:18:11 +0000
Message-ID: <465664.patch.79c2beb552c5@nixpkgs.nixlore.dev>
In-Reply-To: <465664@nixpkgs.nixlore.dev>
References: <465664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465664/commits/79c2beb552c5ab264e099e1e4779431c2a67e3da
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/osc/default.nix b/pkgs/development/python-modules/osc/default.nix
index 3746d9df4685..e6ca2d065a88 100644
--- a/pkgs/development/python-modules/osc/default.nix
+++ b/pkgs/development/python-modules/osc/default.nix
@@ -8,6 +8,7 @@
   rpm,
   urllib3,
   keyring,
+  ruamel-yaml,
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     urllib3
     cryptography
     keyring
+    ruamel-yaml
   ];
 
   postInstall = ''
