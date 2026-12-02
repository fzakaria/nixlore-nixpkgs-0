From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prana-api-client: 0.12.0 -> 0.15.0
Date: Wed, 02 Dec 2026 11:53:26 +0000
Message-ID: <596570.patch.573386cef4cc@nixpkgs.nixlore.dev>
In-Reply-To: <596570@nixpkgs.nixlore.dev>
References: <596570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596570/commits/573386cef4ccd3e32d8025acb2a8a61194f11552
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prana-api-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prana-api-client/default.nix b/pkgs/development/python-modules/prana-api-client/default.nix
index 8c3523ba975d..66431031707e 100644
--- a/pkgs/development/python-modules/prana-api-client/default.nix
+++ b/pkgs/development/python-modules/prana-api-client/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prana-api-client";
-  version = "0.12.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "prana_api_client";
     inherit (finalAttrs) version;
-    hash = "sha256-woERY0H9s8P6z375axzPz2k5VWb0xRJtWcAuWtLFtJU=";
+    hash = "sha256-1tX8A628DhlSga66+Dhx0TGRLq4tHWl7Uolp8IxaLbM=";
   };
 
   build-system = [ setuptools ];
