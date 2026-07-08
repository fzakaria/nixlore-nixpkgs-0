From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-exploit-suggester: unstable-2022-04-01 -> 1.2-unstable-2026-03-20
Date: Wed, 08 Jul 2026 07:11:19 +0000
Message-ID: <539490.patch.fec81a52080f@nixpkgs.nixlore.dev>
In-Reply-To: <539490@nixpkgs.nixlore.dev>
References: <539490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539490/commits/fec81a52080f6f6cc1b2ce7bcee0fe6f586592ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-exploit-suggester/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/linux-exploit-suggester/package.nix b/pkgs/by-name/li/linux-exploit-suggester/package.nix
index 8f74d44ae2ec..224d5ec39740 100644
--- a/pkgs/by-name/li/linux-exploit-suggester/package.nix
+++ b/pkgs/by-name/li/linux-exploit-suggester/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  pname = "linux-exploit-suggester";
-  version = "unstable-2022-04-01";
+  pname = "937cf955501fe7da85994c98f0ca6151194e7c1d";
+  version = "1.2-unstable-2026-03-20";
 
   src = fetchFromGitHub {
     owner = "The-Z-Labs";
     repo = "linux-exploit-suggester";
-    rev = "54a5c01497d6655be88f6262ccad5bc5a5e4f4ec";
-    sha256 = "v0Q8O+aaXEqwWAwGP/u5Nkm4DzM6nM11GI4XbK2PeWM=";
+    rev = "937cf955501fe7da85994c98f0ca6151194e7c1d";
+    hash = "sha256-a6SS1GS0qc1BW0w9Er8LA7K4pRMYnfHtmjUNwBF5Gtg=";
   };
 
   installPhase = ''
@@ -25,10 +25,10 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Tool designed to assist in detecting security deficiencies for given Linux kernel/Linux-based machine";
-    mainProgram = "linux-exploit-suggester";
     homepage = "https://github.com/The-Z-Labs/linux-exploit-suggester";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.linux;
+    mainProgram = "linux-exploit-suggester";
   };
 }
