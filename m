From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] dhcpcd: 10.5.2 -> 10.5.3
Date: Fri, 04 Dec 2026 11:45:27 +0000
Message-ID: <597473.patch.f076e35eb33d@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/f076e35eb33d6dd60a64a6586958b35ac89258df
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114527.DW0NZRNDD4SIoVc3NtmWhn9lGF2AUq5eXiSLjxAkaTE@z>

(cherry picked from commit a11c643fb48e492c4922060ecb86883eb02d0311)
---
 pkgs/by-name/dh/dhcpcd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index ea794291a901..26a0d11c76f8 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dhcpcd";
-  version = "10.5.2";
+  version = "10.5.3";
 
   src = fetchFromGitHub {
     owner = "NetworkConfiguration";
     repo = "dhcpcd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lrV6SaB/HmTptZigZ1Lf28eUPz0igxyT6omZwXDSuGM=";
+    hash = "sha256-kS2EmrIk47w+ZoXjPcAKaXF5otnKlrSa71wPYI3tAtk=";
   };
 
   nativeBuildInputs = [ pkg-config ];
