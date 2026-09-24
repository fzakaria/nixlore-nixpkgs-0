From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-upnp-client: 0.48.1 -> 0.48.2
Date: Thu, 24 Sep 2026 23:23:03 +0000
Message-ID: <566674.patch.0a169fb24cb9@nixpkgs.nixlore.dev>
In-Reply-To: <566674@nixpkgs.nixlore.dev>
References: <566674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566674/commits/0a169fb24cb97626985e16693305085c7cd8f34a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/StevenLooman/async_upnp_client/blob/0.48.2/CHANGES.rst
---
 pkgs/development/python-modules/async-upnp-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index 74d72197f38d..6fe14bf9f1b9 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "async-upnp-client";
-  version = "0.48.1";
+  version = "0.48.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "async_upnp_client";
     tag = version;
-    hash = "sha256-bORaKv0ntXubjGuVNKVRaWeKgqvmN5HEmTYqva8yobQ=";
+    hash = "sha256-NcMuRZ3XNTlMccie6hzQiUY6bCHQ+S8uK+oY/qmxxwQ=";
   };
 
   build-system = [ setuptools ];
