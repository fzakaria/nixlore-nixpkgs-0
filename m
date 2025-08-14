From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdiscover: 0.20 -> 0.21
Date: Thu, 14 Aug 2025 22:40:32 +0000
Message-ID: <433813.patch.15f2026d2349@nixpkgs.nixlore.dev>
In-Reply-To: <433813@nixpkgs.nixlore.dev>
References: <433813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433813/commits/15f2026d234973a7313b1c7a30bb9fa1a267aa5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netdiscover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netdiscover/package.nix b/pkgs/by-name/ne/netdiscover/package.nix
index 7c208f3b7379..c1ad923ddda2 100644
--- a/pkgs/by-name/ne/netdiscover/package.nix
+++ b/pkgs/by-name/ne/netdiscover/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "netdiscover";
-  version = "0.20";
+  version = "0.21";
 
   src = fetchFromGitHub {
     owner = "netdiscover-scanner";
     repo = "netdiscover";
     tag = version;
-    hash = "sha256-I3t9GsgKFo/eJrqYzj8T2Epfi3SURicwRYPBK25uHEw=";
+    hash = "sha256-8m59kdhmH8uxOUCqkvr909DhXDCpMF4grO9ULrrZqjA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
