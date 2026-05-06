From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-qrcode: 0.0.20 -> .0.0.14
Date: Wed, 06 May 2026 15:18:27 +0000
Message-ID: <517342.patch.04e2e667218c@nixpkgs.nixlore.dev>
In-Reply-To: <517342@nixpkgs.nixlore.dev>
References: <517342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517342/commits/04e2e667218c70f24cc0337e8118c31ec0e58b64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netbox-qrcode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
index 24932bcc2a64..f9d1c97ac6e2 100644
--- a/pkgs/development/python-modules/netbox-qrcode/default.nix
+++ b/pkgs/development/python-modules/netbox-qrcode/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "netbox-qrcode";
-  version = "0.0.20";
+  version = ".0.0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-qrcode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7dPMpuJ2nuj9rRmVrfthD+xrEHoUaLFqDJWC6cGGCwY=";
+    hash = "sha256-M0fwNSoq69I0szV7P4UhiZcZNGCndCSf/HdI9FihsBA=";
   };
 
   build-system = [ setuptools ];
