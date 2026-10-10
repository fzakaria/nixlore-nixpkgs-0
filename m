From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.hepunits: add changelog to meta
Date: Sat, 10 Oct 2026 10:49:29 +0000
Message-ID: <572449.patch.d9241fc3d8ac@nixpkgs.nixlore.dev>
In-Reply-To: <572449@nixpkgs.nixlore.dev>
References: <572449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572449/commits/d9241fc3d8ac3b22feda07eac7a3eb65b265632f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepunits/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/hepunits/default.nix b/pkgs/development/python-modules/hepunits/default.nix
index d7fd4d8ed028..b2ba1e70516f 100644
--- a/pkgs/development/python-modules/hepunits/default.nix
+++ b/pkgs/development/python-modules/hepunits/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Units and constants in the HEP system of units";
     homepage = "https://github.com/scikit-hep/hepunits";
+    changelog = "https://github.com/scikit-hep/hepunits/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
