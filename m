From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stripe: 14.2.0 -> 14.4.0
Date: Sat, 28 Feb 2026 13:24:41 +0000
Message-ID: <495201.patch.81483617dc3a@nixpkgs.nixlore.dev>
In-Reply-To: <495201@nixpkgs.nixlore.dev>
References: <495201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495201/commits/81483617dc3a80e34dc65f3a9cacccd7f26ae4ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stripe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stripe/default.nix b/pkgs/development/python-modules/stripe/default.nix
index b8daf548330a..3f41bf07e99c 100644
--- a/pkgs/development/python-modules/stripe/default.nix
+++ b/pkgs/development/python-modules/stripe/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "stripe";
-  version = "14.2.0";
+  version = "14.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nHB8sFA+F5wtnxhzHpTxMzcFtc2dyq5pLbCZla0o1BE=";
+    hash = "sha256-3aoG9eOKWCvvfpPgb8MEuorjtMDCqsQ9oCyEkm8F+go=";
   };
 
   build-system = [ flit-core ];
