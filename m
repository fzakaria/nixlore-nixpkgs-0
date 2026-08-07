From: "MarkRijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Add structured attributes support to hwall
Date: Fri, 07 Aug 2026 17:05:49 +0000
Message-ID: <550241.patch.074e5d84c8d3@nixpkgs.nixlore.dev>
In-Reply-To: <550241@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241/commits/074e5d84c8d3d0af789dfafdd589c6622bf048fb
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable structured attributes for hwall package.
---
 pkgs/by-name/hw/hwall/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
index 07659241a025..fd641b10c85e 100644
--- a/pkgs/by-name/hw/hwall/package.nix
+++ b/pkgs/by-name/hw/hwall/package.nix
@@ -10,6 +10,8 @@
   hicolor-icon-theme,
 }:
 
+__structuredAttrs = true;
+
 rustPlatform.buildRustPackage rec {
   pname = "hwall";
   version = "1.0.5";
