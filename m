From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.python-google-maps-routing-api: 0.0.4 -> 0.0.5
Date: Thu, 10 Dec 2026 17:37:20 +0000
Message-ID: <600436.patch.acf74b5c3faf@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/acf74b5c3fafe7e1acef92da6f6b865b2c42851e
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-google-maps-routing-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-maps-routing-api/default.nix b/pkgs/development/python-modules/python-google-maps-routing-api/default.nix
index 5690a151b02e..0b001d3157e0 100644
--- a/pkgs/development/python-modules/python-google-maps-routing-api/default.nix
+++ b/pkgs/development/python-modules/python-google-maps-routing-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-google-maps-routing-api";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-maps-routing-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rpdedeU/2MQ9dESsVPD90vgWeN9emx48G1i1IooZyiM=";
+    hash = "sha256-kNCZ2Md/dHqXgl3TAUF9XBk1rXHMF4GyFQYO30VwSU8=";
   };
 
   build-system = [ setuptools ];
