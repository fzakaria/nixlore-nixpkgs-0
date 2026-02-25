From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-neutronclient: 11.7.0 -> 11.8.0
Date: Wed, 25 Feb 2026 12:35:12 +0000
Message-ID: <494007.patch.cb60d1a3fb7e@nixpkgs.nixlore.dev>
In-Reply-To: <494007@nixpkgs.nixlore.dev>
References: <494007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494007/commits/cb60d1a3fb7e50903b69f549180e69edd083254b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-neutronclient/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 65d10de5a8ca..80fec3f47fd8 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "python-neutronclient";
-  version = "11.7.0";
+  version = "11.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-neutronclient";
     tag = version;
-    hash = "sha256-nkKADTdqYaPMmQU8Fulc8rE5lmMwPjFonyvMNOBvulA=";
+    hash = "sha256-wf+ZTLaBEzQPRVQOZ6JaqH88ymgGIgtRKKdJi2UvKdM=";
   };
 
   env.PBR_VERSION = version;
