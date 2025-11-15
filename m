From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] garmindb: Add matthiasbeyer as maintainer
Date: Sat, 15 Nov 2025 19:04:39 +0000
Message-ID: <462013.patch.771e0fb0b548@nixpkgs.nixlore.dev>
In-Reply-To: <462013@nixpkgs.nixlore.dev>
References: <462013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462013/commits/771e0fb0b54816b2d796d2df78e2b514192f705f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ga/garmindb/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
index f7e2a6a2b0a9..7d4ded38f5e8 100644
--- a/pkgs/by-name/ga/garmindb/package.nix
+++ b/pkgs/by-name/ga/garmindb/package.nix
@@ -71,7 +71,10 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/tcgoetz/GarminDB/releases/tag/${src.tag}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+      matthiasbeyer
+    ];
     mainProgram = "garmindb";
   };
 }
