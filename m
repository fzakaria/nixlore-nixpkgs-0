From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hydra-core: enable __structuredAttrs
Date: Thu, 21 May 2026 08:37:12 +0000
Message-ID: <522572.patch.9d3598aee983@nixpkgs.nixlore.dev>
In-Reply-To: <522572@nixpkgs.nixlore.dev>
References: <522572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522572/commits/9d3598aee98336c784a3ffb7d0387c554248900a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hydra-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/hydra-core/default.nix b/pkgs/development/python-modules/hydra-core/default.nix
index c24b4b63af13..cc4808cdb629 100644
--- a/pkgs/development/python-modules/hydra-core/default.nix
+++ b/pkgs/development/python-modules/hydra-core/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage (finalAttrs: {
   pname = "hydra-core";
   version = "1.3.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
