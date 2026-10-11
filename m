From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-wattwaechter: 1.1.0 -> 1.2.0
Date: Sun, 11 Oct 2026 20:55:27 +0000
Message-ID: <572960.patch.eff1da467434@nixpkgs.nixlore.dev>
In-Reply-To: <572960@nixpkgs.nixlore.dev>
References: <572960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572960/commits/eff1da467434ae5408a91a0c8764af85d14fbc9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-wattwaechter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-wattwaechter/default.nix b/pkgs/development/python-modules/aio-wattwaechter/default.nix
index 466c8f726089..dab5fb654ea2 100644
--- a/pkgs/development/python-modules/aio-wattwaechter/default.nix
+++ b/pkgs/development/python-modules/aio-wattwaechter/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-wattwaechter";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SmartCircuits-GmbH";
     repo = "WattWaechter-PyPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hM2DGQBEUr1HYd0CDdjRdFA7+HKaF2kLVFrAWCjP+CU=";
+    hash = "sha256-1qtjw7QcEe/hrr55FrZqKLXj5tG5z5S62QrWdk54Yqs=";
   };
 
   build-system = [ setuptools ];
