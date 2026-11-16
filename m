From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.joblib: add Filippo-Galli to maintainers
Date: Mon, 16 Nov 2026 09:23:29 +0000
Message-ID: <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
In-Reply-To: <588941@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941/commits/0135387f4a67d92757891a2c48d116697c57557b
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/joblib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index 8a74627a42bc..c8f71bda8e10 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -77,6 +77,8 @@ buildPythonPackage (finalAttrs: {
     description = "Lightweight pipelining: using Python functions as pipeline jobs";
     homepage = "https://joblib.readthedocs.io/";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = [
+      lib.maintainers.Filippo-Galli
+    ];
   };
 })
