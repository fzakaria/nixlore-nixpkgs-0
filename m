From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytransportnswv2: 2.0.8 -> 2.2.0
Date: Mon, 15 Dec 2025 10:18:35 +0000
Message-ID: <470986.patch.3729124b4b63@nixpkgs.nixlore.dev>
In-Reply-To: <470986@nixpkgs.nixlore.dev>
References: <470986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470986/commits/3729124b4b639fb21163768e6b16aa0b43c85ddc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytransportnswv2/default.nix            | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytransportnswv2/default.nix b/pkgs/development/python-modules/pytransportnswv2/default.nix
index 5e2283d3e5a8..2174054962b6 100644
--- a/pkgs/development/python-modules/pytransportnswv2/default.nix
+++ b/pkgs/development/python-modules/pytransportnswv2/default.nix
@@ -10,13 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pytransportnswv2";
-  version = "2.0.8";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "PyTransportNSWv2";
-    inherit version;
-    hash = "sha256-+hE5onXQ/Isv+U7y9+CphpYTOW7CsMxR7M8jZS1djSs=";
+    inherit pname version;
+    hash = "sha256-gQhXq2ZnpXMYdicDN3QWenF+kezbA9ByrzATVdybMNM=";
   };
 
   build-system = [ setuptools ];
