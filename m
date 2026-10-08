From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] ironcalc: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:28 +0000
Message-ID: <571869.patch.9210ecc047b7@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/9210ecc047b74bcac0afd8f069e0d119abde99b8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironcalc/python.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/python.nix b/pkgs/by-name/ir/ironcalc/python.nix
index 1b96d2cd7c64..f2dd25148b2f 100644
--- a/pkgs/by-name/ir/ironcalc/python.nix
+++ b/pkgs/by-name/ir/ironcalc/python.nix
@@ -19,8 +19,6 @@ buildPythonPackage {
     cd bindings/python
   '';
 
-  __structuredAttrs = true;
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (ironcalc) src;
     hash = ironcalc.cargoHash;
