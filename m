From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: 4.0.0-unstable-2026-05-08 -> 4.0.0-unstable-2026-06-05
Date: Wed, 20 May 2026 18:30:45 +0000
Message-ID: <522325.patch.c07f3cf7db31@nixpkgs.nixlore.dev>
In-Reply-To: <522325@nixpkgs.nixlore.dev>
References: <522325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522325/commits/c07f3cf7db318b4d06a96803c2fe152a6a4d5e61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index c2f78e54ec82..9fec0f1f675e 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "material-symbols";
-  version = "4.0.0-unstable-2026-05-08";
+  version = "4.0.0-unstable-2026-06-05";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "material-design-icons";
-    rev = "5a4e1b7fd26f11ce3d2abf7d7fcd13274f874e6c";
-    hash = "sha256-XVza/duC2hsBrT6Ty1XxJy0m/lpuBt2rVoUo5B1JmUc=";
+    rev = "27aa4d49e4fabcb2a7f3acc86d205d33b159fad3";
+    hash = "sha256-l8uXZZZ0rtQIYiEua8xmpuacLiR8hVjclAyc9dUI8z8=";
     sparseCheckout = [ "variablefont" ];
   };
 
