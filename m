From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-11-14 -> 0-unstable-2026-11-29
Date: Wed, 02 Dec 2026 19:05:27 +0000
Message-ID: <596764.patch.797a8f49efd5@nixpkgs.nixlore.dev>
In-Reply-To: <596764@nixpkgs.nixlore.dev>
References: <596764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596764/commits/797a8f49efd5a4f234e9cf6c04cc4d602c0b6e43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index 57949388ba70..868478e8e584 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-11-14";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "0cf3d63c61d07a84834c031bad4ef8ac39b322d0";
-    hash = "sha256-vi9JMdSN3vdkHwVowTsJ1EEvYcaH92cb/VM47m8kRfY=";
+    rev = "f71b73bf45473920250de715b2d082eca554c7ec";
+    hash = "sha256-mZifGT+UM2x6+TqsRFSLPPDSCNWh3wQU3FRRtH+d/kQ=";
   };
 
   installPhase = # bash
