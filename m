From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-upnp-client: 0.48.1 -> 0.48.2
Date: Wed, 23 Sep 2026 08:37:46 +0000
Message-ID: <566117.patch.8a7dadc3b318@nixpkgs.nixlore.dev>
In-Reply-To: <566117@nixpkgs.nixlore.dev>
References: <566117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566117/commits/8a7dadc3b318ad52f06ebe3b8abb4858d9dd9938
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
