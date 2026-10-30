From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] python3Packages.python-neutronclient: 11.8.0 -> 14.0.0
Date: Fri, 30 Oct 2026 11:21:31 +0000
Message-ID: <580938.patch.8c3ad0fcb1b5@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/8c3ad0fcb1b5b388454ed735604ea94dacf39d4a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-neutronclient/compare/11.8.0...14.0.0
---
 .../python-modules/python-neutronclient/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 0af9ff9cc5d7..b59fa34d7445 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-neutronclient";
-  version = "11.8.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-neutronclient";
     tag = finalAttrs.version;
-    hash = "sha256-wf+ZTLaBEzQPRVQOZ6JaqH88ymgGIgtRKKdJi2UvKdM=";
+    hash = "sha256-b2bw+O28bM761LAhlRjqDUj9bebrkLCyHFdumOMG0qE=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
