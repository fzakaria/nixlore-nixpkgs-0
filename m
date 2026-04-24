From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ecwolf: Removed unused fetchpatch
Date: Fri, 24 Apr 2026 22:59:09 +0000
Message-ID: <513217.patch.ed28d513ca53@nixpkgs.nixlore.dev>
In-Reply-To: <513217@nixpkgs.nixlore.dev>
References: <513217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513217/commits/ed28d513ca53fee840cf2a5589af7758d624a760
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2f530fd78ee5a89ba0ceabff4fb3e4971788603b removed all uses of fetchpatch
from pkgs/by-name/ec/ecwolf/package.nix but did not remove fetchpatch
from the function’s parameter list. This change fixes that mistake.
---
 pkgs/by-name/ec/ecwolf/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index 91ee86673271..12f019fa9a8c 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -15,7 +15,6 @@
   writers,
   python3Packages,
   nix-update,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
