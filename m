From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2026-03-13 -> 0-unstable-2026-08-15
Date: Tue, 18 Aug 2026 06:20:00 +0000
Message-ID: <553810.patch.e7d57ee70cb5@nixpkgs.nixlore.dev>
In-Reply-To: <553810@nixpkgs.nixlore.dev>
References: <553810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553810/commits/e7d57ee70cb5fd8f6cf3b6fb630b8ce49f131b84
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Fred78290/nct6687d/compare/cedda8bff09a4083e07414fb80fdc3901e7ab544...4864fd681346119cf17417f82934a8ce05d88ff6
---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index 1f181e604566..f34fb24c82ea 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2026-08-08";
+  version = "0-unstable-2026-08-15";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "163ffdcc3928a2bb04acdf9607e45f98eeb46b8a";
-    hash = "sha256-MuLaKpXdW2HzzTXFsGovqj7qWvBUdFpmXAv5pLqzYTo=";
+    rev = "4864fd681346119cf17417f82934a8ce05d88ff6";
+    hash = "sha256-NFoJTDAsSzamZVrx7Tqojb2OBCC73MNc5xugvkonR7w=";
   };
 
   setSourceRoot = ''
