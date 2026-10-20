From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.jaxopt: enable __structuredAttrs
Date: Tue, 20 Oct 2026 14:29:50 +0000
Message-ID: <576430.patch.20524a818635@nixpkgs.nixlore.dev>
In-Reply-To: <576430@nixpkgs.nixlore.dev>
References: <576430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576430/commits/20524a8186359b63d0e9a7d2c90be109a8be586b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index 2ea513c2a09e..1138df6e3cbb 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage (finalAttrs: {
   pname = "jaxopt";
   version = "0.8.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "google";
