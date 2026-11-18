From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslotest: 6.1.1 -> 6.2.0
Date: Wed, 18 Nov 2026 22:03:10 +0000
Message-ID: <590099.patch.c4a8bf51b67d@nixpkgs.nixlore.dev>
In-Reply-To: <590099@nixpkgs.nixlore.dev>
References: <590099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590099/commits/c4a8bf51b67d4e4992005a1152eccc23faebf7d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslotest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslotest/default.nix b/pkgs/development/python-modules/oslotest/default.nix
index fe06eb750d60..b5d400fc1bb7 100644
--- a/pkgs/development/python-modules/oslotest/default.nix
+++ b/pkgs/development/python-modules/oslotest/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oslotest";
-  version = "6.1.1";
+  version = "6.2.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslotest";
     tag = finalAttrs.version;
-    hash = "sha256-r66NyNazyLkqzlORleWgHuJkotBt37cXcnZJBUjaEAo=";
+    hash = "sha256-QberxjPL+bEI0DzOjEmP3bBK4z8ZxtCH8lRtXoqQzyA=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
