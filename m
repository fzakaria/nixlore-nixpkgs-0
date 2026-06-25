From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] charls: 2.4.3 -> 2.4.4
Date: Thu, 25 Jun 2026 11:35:54 +0000
Message-ID: <535256.patch.73fe63f4aaf6@nixpkgs.nixlore.dev>
In-Reply-To: <535256@nixpkgs.nixlore.dev>
References: <535256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535256/commits/73fe63f4aaf6422c87c8f9416f04800bc2b449b0
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efa08470fb9d905ffac13ef22164ae67b4d2287d)
---
 pkgs/by-name/ch/charls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/charls/package.nix b/pkgs/by-name/ch/charls/package.nix
index 185032672b8a..3ebaf981b535 100644
--- a/pkgs/by-name/ch/charls/package.nix
+++ b/pkgs/by-name/ch/charls/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "charls";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "team-charls";
     repo = "charls";
     tag = version;
-    hash = "sha256-U21SdVRTPNI5BFGOyM3Y/ByKDP6ZI2g/BtAJYXH5Dv4=";
+    hash = "sha256-0NfTQfGw89SksrLRX81moj6uFrh1I67JMeT16Wcus1c=";
   };
 
   postPatch = ''
