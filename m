From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.open-garage: 0.2.0 -> 0.3.1
Date: Thu, 17 Sep 2026 06:00:37 +0000
Message-ID: <564118.patch.c80b17502252@nixpkgs.nixlore.dev>
In-Reply-To: <564118@nixpkgs.nixlore.dev>
References: <564118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564118/commits/c80b17502252fbc2aa07d8c80cd571bc37580144
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/open-garage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/open-garage/default.nix b/pkgs/development/python-modules/open-garage/default.nix
index e5c77c6da0a0..84da518305b2 100644
--- a/pkgs/development/python-modules/open-garage/default.nix
+++ b/pkgs/development/python-modules/open-garage/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "open-garage";
-  version = "0.2.0";
+  version = "0.3.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyOpenGarage";
     rev = version;
-    hash = "sha256-iJ7HcJhpTceFpHTUdNZOYDuxUWZGWPmZ9lxD3CyGvk8=";
+    hash = "sha256-b+UHfVlamhRU2VIT7VT8nh+y6bQYowaTESXkHX414Fk=";
   };
 
   propagatedBuildInputs = [
