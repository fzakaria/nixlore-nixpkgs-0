From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] dialogbox: modernise, remove recursiveness in drv
Date: Tue, 11 Nov 2025 20:10:17 +0000
Message-ID: <460756.patch.20eb1a5ece4c@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/20eb1a5ece4cfc3d44993ff4b1826e2e866a4007
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dialogbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/dialogbox/default.nix b/pkgs/tools/misc/dialogbox/default.nix
index 4be8bdc21aee..f11bce479b4a 100644
--- a/pkgs/tools/misc/dialogbox/default.nix
+++ b/pkgs/tools/misc/dialogbox/default.nix
@@ -7,13 +7,13 @@
   qtbase,
 }:
 
-mkDerivation rec {
+mkDerivation {
   pname = "dialogbox";
   version = "1.0+unstable=2020-11-16";
 
   src = fetchFromGitHub {
     owner = "martynets";
-    repo = pname;
+    repo = "dialogbox";
     rev = "6989740746f376becc989ab2698e77d14186a0f9";
     hash = "sha256-paTas3KbV4yZ0ePnrOH1S3bLLHDddFml1h6b6azK4RQ=";
   };
