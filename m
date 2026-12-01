From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: 10.5.2 -> 10.5.3
Date: Tue, 01 Dec 2026 04:02:16 +0000
Message-ID: <595932.patch.43da9b74ba63@nixpkgs.nixlore.dev>
In-Reply-To: <595932@nixpkgs.nixlore.dev>
References: <595932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595932/commits/43da9b74ba634a29667ce1f528a0ee8c2041ac33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
