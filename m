From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-engineio: 4.13.5 -> 4.15.1
Date: Thu, 06 Aug 2026 12:05:16 +0000
Message-ID: <549856.patch.9cfab64a073b@nixpkgs.nixlore.dev>
In-Reply-To: <549856@nixpkgs.nixlore.dev>
References: <549856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549856/commits/9cfab64a073b8c64a8deec4fdccc315bf93f9497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-engineio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-engineio/default.nix b/pkgs/development/python-modules/python-engineio/default.nix
index 4ce9944567f0..3b9005e0752e 100644
--- a/pkgs/development/python-modules/python-engineio/default.nix
+++ b/pkgs/development/python-modules/python-engineio/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "python-engineio";
-  version = "4.13.5";
+  version = "4.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-engineio";
     tag = "v${version}";
-    hash = "sha256-RK6biy3X5xEgltjV/EhpBcbUBeVcayCdYTEfy5cJPFw=";
+    hash = "sha256-eGpTAzOKuaCT+oj88RIkxXAQceNFnBG/9s6ht6GBNbw=";
   };
 
   build-system = [ setuptools ];
