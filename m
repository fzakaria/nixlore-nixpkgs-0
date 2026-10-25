From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openstackclient: 10.3.0 -> 10.5.0
Date: Sun, 25 Oct 2026 14:17:00 +0000
Message-ID: <578814.patch.82d4b7e939fd@nixpkgs.nixlore.dev>
In-Reply-To: <578814@nixpkgs.nixlore.dev>
References: <578814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578814/commits/82d4b7e939fd1d0e1d7b7fdc8c379131ff2ab908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-openstackclient/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index e15125c39a3d..de508b436f0e 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-openstackclient";
-  version = "10.3.0";
+  version = "10.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-openstackclient";
     tag = finalAttrs.version;
-    hash = "sha256-xOvDAwnJGYbMJDG+lO1TCLRFavlciJRVmbjYqU/E1DY=";
+    hash = "sha256-xhRJFp5gNEzCNrI4MHCKVcSyWoKfgcnb+g+yU9CIAY8=";
   };
 
   env.PBR_VERSION = finalAttrs.version;
