From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydeck: 0.9.2 -> 0.9.3
Date: Thu, 23 Apr 2026 18:43:16 +0000
Message-ID: <512861.patch.8adc3a784a7e@nixpkgs.nixlore.dev>
In-Reply-To: <512861@nixpkgs.nixlore.dev>
References: <512861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512861/commits/8adc3a784a7ef4f500880666e42e8f2a7c64dc11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
index 866834959dfd..6c5c41ccc494 100644
--- a/pkgs/development/python-modules/pydeck/default.nix
+++ b/pkgs/development/python-modules/pydeck/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "pydeck";
-  version = "0.9.2";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wQ2QNegerWOFJkysjRlAJHH2hmoVyh998UAPUhQrz4c=";
+    hash = "sha256-aVd1y/5R9f3/vZc1ukaZh/3F78lrxAoO5ICBcFCceLI=";
   };
 
   # upstream has an invalid pyproject.toml
