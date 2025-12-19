From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usb-modeswitch-data: 20191128 -> 20251207
Date: Fri, 19 Dec 2025 09:33:08 +0000
Message-ID: <472325.patch.fca37d457baf@nixpkgs.nixlore.dev>
In-Reply-To: <472325@nixpkgs.nixlore.dev>
References: <472325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472325/commits/fca37d457baf8811a45b7cd74df69189b3da832e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usb-modeswitch/data.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usb-modeswitch/data.nix b/pkgs/by-name/us/usb-modeswitch/data.nix
index 64ca4d67c68f..347f19b48115 100644
--- a/pkgs/by-name/us/usb-modeswitch/data.nix
+++ b/pkgs/by-name/us/usb-modeswitch/data.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "usb-modeswitch-data";
-  version = "20191128";
+  version = "20251207";
 
   src = fetchurl {
     url = "http://www.draisberghof.de/usb_modeswitch/${pname}-${version}.tar.bz2";
-    sha256 = "1ygahl3r26r38ai8yyblq9nhf3v5i6n6r6672p5wf88wg5h9n0rz";
+    sha256 = "sha256-C7EtZK7l5GfDGvYaU/uCj/eqWcVKgsqF7u3kxWkL+mY=";
   };
 
   doInstallCheck = true;
