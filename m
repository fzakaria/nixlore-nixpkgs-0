From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simavr: add Patryk27 as maintainer
Date: Fri, 28 Nov 2025 17:06:44 +0000
Message-ID: <465994.patch.339719b0b4e4@nixpkgs.nixlore.dev>
In-Reply-To: <465994@nixpkgs.nixlore.dev>
References: <465994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465994/commits/339719b0b4e4f655148f860b7510982b5097cc83
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/simavr/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index 19a993f07896..b6488baca834 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -21,6 +21,7 @@ let
       avrSuffixSalt = avrgcc.suffixSalt;
     };
   } ./setup-hook-darwin.sh;
+
 in
 stdenv.mkDerivation rec {
   pname = "simavr";
@@ -68,7 +69,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/buserror/simavr";
     license = licenses.gpl3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ goodrone ];
-  };
 
+    maintainers = with maintainers; [
+      goodrone
+      patryk27
+    ];
+  };
 }
