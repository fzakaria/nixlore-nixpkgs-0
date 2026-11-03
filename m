From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiboot: 20261002-115811 -> 20261103-150646
Date: Tue, 03 Nov 2026 21:26:38 +0000
Message-ID: <582835.patch.b9b92cff797d@nixpkgs.nixlore.dev>
In-Reply-To: <582835@nixpkgs.nixlore.dev>
References: <582835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582835/commits/b9b92cff797d326e2f2850fdfe344f5daadeb1be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpiboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index 1df4b0f02aee..6d8a7e5055a8 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpiboot";
-  version = "20261002-115811";
+  version = "20261103-150646";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "usbboot";
     tag = finalAttrs.version;
-    hash = "sha256-+AaJAbBqDpYT4YQdSxyNo4zqWM3/spF8uDVV1HiI1Lw=";
+    hash = "sha256-9h7oqg5QHIWJfp6oUYvJ+y6yzJp+Hd7WVFGerr2a7TM=";
     fetchSubmodules = true;
   };
 
