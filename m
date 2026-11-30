From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.proton-vpn-api-core: add schembriaiden as maintainer
Date: Mon, 30 Nov 2026 11:34:41 +0000
Message-ID: <595520.patch.72c491446e2b@nixpkgs.nixlore.dev>
In-Reply-To: <595520@nixpkgs.nixlore.dev>
References: <595520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595520/commits/72c491446e2bc2cc366205a677518b2c1f2ecef8
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proton-vpn-api-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 816b71b32e89..5c38f9de1e32 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -198,6 +198,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       anthonyroussel
       rapiteanu
+      schembriaiden
     ];
   };
 })
