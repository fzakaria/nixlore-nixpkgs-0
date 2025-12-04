From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-toolbox: 1.3.1 -> 1.3.2
Date: Thu, 04 Dec 2025 04:38:31 +0000
Message-ID: <467724.patch.d3dfb42c9a21@nixpkgs.nixlore.dev>
In-Reply-To: <467724@nixpkgs.nixlore.dev>
References: <467724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467724/commits/d3dfb42c9a212492a5f1a321502748ed6beaeacb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-toolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-toolbox/default.nix b/pkgs/development/python-modules/python-toolbox/default.nix
index a6f49f9ad8f9..ab9407912425 100644
--- a/pkgs/development/python-modules/python-toolbox/default.nix
+++ b/pkgs/development/python-modules/python-toolbox/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "python-toolbox";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cool-RR";
     repo = "python_toolbox";
     tag = version;
-    hash = "sha256-pbo4vhypM97OXh6CxK42EbZdrXljvj5rmP9C9RDPo5g=";
+    hash = "sha256-DzrA1c3rAo/8DnYo0DE7Kft0uCBqEwdAaUDjg4K2Mn4=";
   };
 
   build-system = [ setuptools ];
