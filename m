From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-troveclient: 8.9.0 -> 8.10.0
Date: Fri, 06 Mar 2026 10:38:06 +0000
Message-ID: <497172.patch.c68ef0e485e8@nixpkgs.nixlore.dev>
In-Reply-To: <497172@nixpkgs.nixlore.dev>
References: <497172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497172/commits/c68ef0e485e8a30770f576bd278cfdef25076201
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-troveclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-troveclient/default.nix b/pkgs/development/python-modules/python-troveclient/default.nix
index 9f292af4ce07..f0a2b48bf91b 100644
--- a/pkgs/development/python-modules/python-troveclient/default.nix
+++ b/pkgs/development/python-modules/python-troveclient/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "python-troveclient";
-  version = "8.9.0";
+  version = "8.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-troveclient";
     tag = version;
-    hash = "sha256-iyCI/0He2vG6VNBCQ9sbQoUYkgn6ciWrnfACQDKuJ6M=";
+    hash = "sha256-ayNRhT337eG6NJM2ugAqiH6st+2s4gySIeNQ4jJb8nU=";
   };
 
   env.PBR_VERSION = version;
