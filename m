From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.casa-formats-io: 0.3.0 -> 0.3.1
Date: Sun, 11 Oct 2026 17:51:23 +0000
Message-ID: <572903.patch.952183c5de14@nixpkgs.nixlore.dev>
In-Reply-To: <572903@nixpkgs.nixlore.dev>
References: <572903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572903/commits/952183c5de1487bfb77acac576ece0d99ce15a0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casa-formats-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/casa-formats-io/default.nix b/pkgs/development/python-modules/casa-formats-io/default.nix
index 0afbc9ef1e30..e35f47be190f 100644
--- a/pkgs/development/python-modules/casa-formats-io/default.nix
+++ b/pkgs/development/python-modules/casa-formats-io/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "casa-formats-io";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "casa_formats_io";
     inherit (finalAttrs) version;
-    hash = "sha256-FpQj0XeZ7vvOzUM/+5qG6FRwNXl3gzoUBItYdQ1M4m4=";
+    hash = "sha256-m3ETLE88Pubm/A6qETjsFJQBl8NkzcJn+iSPvMvxoGk=";
   };
 
   build-system = [ setuptools-scm ];
