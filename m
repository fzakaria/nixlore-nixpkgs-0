From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-image: 0.14.2 -> 0.14.4
Date: Wed, 18 Nov 2026 08:40:39 +0000
Message-ID: <589819.patch.0cd54afa80d5@nixpkgs.nixlore.dev>
In-Reply-To: <589819@nixpkgs.nixlore.dev>
References: <589819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589819/commits/0cd54afa80d5a18540f2fde7004c4c8b2485c152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-image/default.nix b/pkgs/development/python-modules/textual-image/default.nix
index 7fd2c57521a7..98f11bcfbd3b 100644
--- a/pkgs/development/python-modules/textual-image/default.nix
+++ b/pkgs/development/python-modules/textual-image/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-image";
-  version = "0.14.2";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lnqs";
     repo = "textual-image";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X9J4RNh1FJRGavCUJQLe+s/CACKg1Qg69BlittNXWFg=";
+    hash = "sha256-pUuTBwSHwkqpNaFrpxmJaByvRW3WFivsrl25CsIpM8w=";
   };
 
   build-system = [ uv-build ];
