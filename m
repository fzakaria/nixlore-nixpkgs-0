From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qusb2snes: 0.7.35 -> 0.7.42
Date: Sun, 11 Oct 2026 13:31:01 +0000
Message-ID: <572810.patch.56230deb680c@nixpkgs.nixlore.dev>
In-Reply-To: <572810@nixpkgs.nixlore.dev>
References: <572810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572810/commits/56230deb680c3e2ef850e90b9018cc0f1384bbea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qusb2snes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
index ae272cc1196b..29c1842c29e7 100644
--- a/pkgs/by-name/qu/qusb2snes/package.nix
+++ b/pkgs/by-name/qu/qusb2snes/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qusb2snes";
-  version = "0.7.35";
+  version = "0.7.42";
 
   src = fetchFromGitHub {
     owner = "Skarsnik";
     repo = "QUsb2snes";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-521L4awWr4L2W12vAZUMheq4plXUXKYo4d3S6AfHgPA=";
+    hash = "sha256-rtxwHYT1EebmjpwSy4mBEkVTXgXt4N91DB/HSXrWK3c=";
   };
 
   nativeBuildInputs = [
