From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-protobuf: 6.32.1.20260221 -> 7.35.1.20261122
Date: Mon, 17 Aug 2026 05:32:50 +0000
Message-ID: <553528.patch.d5f47c8a924d@nixpkgs.nixlore.dev>
In-Reply-To: <553528@nixpkgs.nixlore.dev>
References: <553528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553528/commits/d5f47c8a924dee4c0e6c5c4c903f09395bbf7c4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-protobuf/default.nix b/pkgs/development/python-modules/types-protobuf/default.nix
index f8df56a48828..fe5786029e42 100644
--- a/pkgs/development/python-modules/types-protobuf/default.nix
+++ b/pkgs/development/python-modules/types-protobuf/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-protobuf";
-  version = "6.32.1.20260221";
+  version = "7.35.1.20261122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_protobuf";
     inherit (finalAttrs) version;
-    hash = "sha256-bV+wYKYWv7B2y7YbSzw5afX8i+xYEPmi9+ZI7ly8v24=";
+    hash = "sha256-cFZE8MhhglLqz4eAR9xkm4deuPS3UY3zNlExczNKGXY=";
   };
 
   build-system = [ setuptools ];
