From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlink-grpc-core: 1.2.4 -> 1.2.5
Date: Mon, 23 Mar 2026 15:51:18 +0000
Message-ID: <502689.patch.932cadedd943@nixpkgs.nixlore.dev>
In-Reply-To: <502689@nixpkgs.nixlore.dev>
References: <502689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502689/commits/932cadedd943f16a5a29965a904a96925eac21d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/starlink-grpc-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlink-grpc-core/default.nix b/pkgs/development/python-modules/starlink-grpc-core/default.nix
index 54fd3c36daf4..7e536a673151 100644
--- a/pkgs/development/python-modules/starlink-grpc-core/default.nix
+++ b/pkgs/development/python-modules/starlink-grpc-core/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "starlink-grpc-core";
-  version = "1.2.4";
+  version = "1.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sparky8512";
     repo = "starlink-grpc-tools";
     tag = "v${version}";
-    hash = "sha256-kOs/kzlWXMRDGi3bhpT+rqznaqZ1609X9n2BnOaqTFQ=";
+    hash = "sha256-+KQ0zzgbqnzeQZXBTxnclJQbRioirK8Ym4EjJSQA3ZE=";
   };
 
   pypaBuildFlags = [ "packaging" ];
