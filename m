From: "Michael Rodler" <m@mrodler.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-doi: 0.1.1 -> 0.2
Date: Tue, 12 Aug 2025 18:43:06 +0000
Message-ID: <433163.patch.d6f5a4b54ca3@nixpkgs.nixlore.dev>
In-Reply-To: <433163@nixpkgs.nixlore.dev>
References: <433163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433163/commits/d6f5a4b54ca360a5b6cf599f537000e7fc22a6ef
X-GitHub-Login: f0rki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-doi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-doi/default.nix b/pkgs/development/python-modules/python-doi/default.nix
index c624d1284532..37494e57e1e4 100644
--- a/pkgs/development/python-modules/python-doi/default.nix
+++ b/pkgs/development/python-modules/python-doi/default.nix
@@ -7,21 +7,21 @@
 
 buildPythonPackage rec {
   pname = "python-doi";
-  version = "0.1.1";
+  version = "0.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "papis";
     repo = "python-doi";
     rev = "v${version}";
-    sha256 = "1wa5inh2a0drjswrnhjv6m23mvbfdgqj2jb8fya7q0armzp7l6fr";
+    sha256 = "sha256-c5Wo/bJuHwAG7XOy4Re9joYw14jWZ6QaRB4Wsk8StL0=";
   };
 
   disabled = !isPy3k;
 
   meta = with lib; {
     description = "Python library to work with Document Object Identifiers (doi)";
-    homepage = "https://github.com/alejandrogallo/python-doi";
+    homepage = "https://github.com/papis/python-doi";
     maintainers = with maintainers; [ teto ];
   };
 }
