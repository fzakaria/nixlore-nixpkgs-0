From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.functions-framework: relax cloudevents dependency
Date: Sun, 31 Aug 2025 15:07:13 +0000
Message-ID: <438940.patch.a7a8645787d0@nixpkgs.nixlore.dev>
In-Reply-To: <438940@nixpkgs.nixlore.dev>
References: <438940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438940/commits/a7a8645787d0e90ba45a2c3619e3e679ca603ed9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/functions-framework/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/functions-framework/default.nix b/pkgs/development/python-modules/functions-framework/default.nix
index 20cd253b2e0a..7eb5d55ec7e9 100644
--- a/pkgs/development/python-modules/functions-framework/default.nix
+++ b/pkgs/development/python-modules/functions-framework/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "cloudevents"
+  ];
   dependencies = [
     click
     cloudevents
