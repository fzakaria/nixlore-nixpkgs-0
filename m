From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.influxdb-client: 1.49.0 -> 1.50.0
Date: Wed, 28 Jan 2026 23:54:09 +0000
Message-ID: <484903.patch.6d04b4cbf6f2@nixpkgs.nixlore.dev>
In-Reply-To: <484903@nixpkgs.nixlore.dev>
References: <484903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484903/commits/6d04b4cbf6f265bf727cec5e5ff27cc7e9b14106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/influxdb-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/influxdb-client/default.nix b/pkgs/development/python-modules/influxdb-client/default.nix
index ba0c5e43bc62..cce03cedc8c8 100644
--- a/pkgs/development/python-modules/influxdb-client/default.nix
+++ b/pkgs/development/python-modules/influxdb-client/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "influxdb-client";
-  version = "1.49.0";
+  version = "1.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb-client-python";
     tag = "v${version}";
-    hash = "sha256-lu3we/KXwP3oC9bfv6gzbwacOVLGSuPBf9giwmsHXgI=";
+    hash = "sha256-39ioVlTgvICHArTNhfXZQ+WrUda2B5LxLtMwXWp6krU=";
   };
 
   build-system = [ setuptools ];
