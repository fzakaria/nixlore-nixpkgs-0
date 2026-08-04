From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] python3Packages.azure-mgmt-signalr: 1.2.0 -> 2.0.0b2
Date: Tue, 04 Aug 2026 07:30:10 +0000
Message-ID: <549051.patch.30df5cee181e@nixpkgs.nixlore.dev>
In-Reply-To: <549051@nixpkgs.nixlore.dev>
References: <549051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549051/commits/30df5cee181e0584ca67a2bd8a8d43644140d5f6
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/azure-mgmt-signalr/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-signalr/default.nix b/pkgs/development/python-modules/azure-mgmt-signalr/default.nix
index ad28590746cf..dbd255d38d1e 100644
--- a/pkgs/development/python-modules/azure-mgmt-signalr/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-signalr/default.nix
@@ -11,15 +11,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-signalr";
-  version = "1.2.0";
+  version = "2.0.0b2";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    extension = "zip";
-    hash = "sha256-jbFhVoJbObpvcVJr2VoUzY5CmSblJ6OK7Q3l17SARfg=";
+    extension = "tar.gz";
+    hash = "sha256-05PUV8ouAKq/xhGxVEWIzDop0a7WDTV5mGVSC4sv9P4=";
   };
 
   build-system = [ setuptools ];
