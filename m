From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-neutronclient: 11.6.0 -> 11.7.0
Date: Fri, 09 Jan 2026 01:00:58 +0000
Message-ID: <478245.patch.564c084db7c6@nixpkgs.nixlore.dev>
In-Reply-To: <478245@nixpkgs.nixlore.dev>
References: <478245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478245/commits/564c084db7c6e83139c8242746ddf23e08be633f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-neutronclient/default.nix         | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 217d4cdb0aab..65d10de5a8ca 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -14,7 +14,6 @@
   oslo-log,
   oslo-serialization,
   oslo-utils,
-  os-client-config,
   keystoneauth1,
   python-keystoneclient,
   requests,
@@ -33,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "python-neutronclient";
-  version = "11.6.0";
+  version = "11.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-neutronclient";
     tag = version;
-    hash = "sha256-nz7KiFe8IWJypGCjFgrEgGTEsC0xlW3YG/QRNJUzcpc=";
+    hash = "sha256-nkKADTdqYaPMmQU8Fulc8rE5lmMwPjFonyvMNOBvulA=";
   };
 
   env.PBR_VERSION = version;
@@ -60,7 +59,6 @@ buildPythonPackage rec {
     oslo-log
     oslo-serialization
     oslo-utils
-    os-client-config
     keystoneauth1
     python-keystoneclient
     requests
