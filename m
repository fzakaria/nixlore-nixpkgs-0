From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.optuna: enable __structuredAttrs
Date: Thu, 28 May 2026 08:18:06 +0000
Message-ID: <525139.patch.bbbf66e9c924@nixpkgs.nixlore.dev>
In-Reply-To: <525139@nixpkgs.nixlore.dev>
References: <525139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525139/commits/bbbf66e9c9240ff794640fb2ddf3769bddfc1757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optuna/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 92ebd46a86f0..86aa7a8a802b 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -45,6 +45,7 @@ buildPythonPackage (finalAttrs: {
   pname = "optuna";
   version = "4.8.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "optuna";
