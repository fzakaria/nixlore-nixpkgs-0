From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gflanguages: 0.7.9 -> 0.7.10
Date: Tue, 25 Aug 2026 10:56:11 +0000
Message-ID: <556370.patch.05a12d8fb161@nixpkgs.nixlore.dev>
In-Reply-To: <556370@nixpkgs.nixlore.dev>
References: <556370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556370/commits/05a12d8fb16152cb8c4bb97fcf176ebbd7dfc320
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gflanguages/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
index 0072dc6945f3..a9ab94c90ecc 100644
--- a/pkgs/development/python-modules/gflanguages/default.nix
+++ b/pkgs/development/python-modules/gflanguages/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "gflanguages";
-  version = "0.7.9";
+  version = "0.7.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-57a0dvGuwGux9fuOnBEoZCnbJ0RQ+T0+5SCUrSro5BE=";
+    hash = "sha256-d5tSIlJhwlJ/8lwYlfLoPglV57+bNehlnghDwk4nNU0=";
   };
 
   # Relax the dependency on protobuf 3. Other packages in the Google Fonts
