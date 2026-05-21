From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2026-03-13 -> 0-unstable-2026-08-08
Date: Thu, 21 May 2026 03:16:07 +0000
Message-ID: <522461.patch.856bb03fa0a2@nixpkgs.nixlore.dev>
In-Reply-To: <522461@nixpkgs.nixlore.dev>
References: <522461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522461/commits/856bb03fa0a2b5a9e4c493515c7e452c97a99a68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index b4d26d43aa7f..1f181e604566 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2026-03-13";
+  version = "0-unstable-2026-08-08";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "cedda8bff09a4083e07414fb80fdc3901e7ab544";
-    hash = "sha256-+9gGpr004hKvvQeadTOwFe4gZvmx5bO1jWmlmt4NfSo=";
+    rev = "163ffdcc3928a2bb04acdf9607e45f98eeb46b8a";
+    hash = "sha256-MuLaKpXdW2HzzTXFsGovqj7qWvBUdFpmXAv5pLqzYTo=";
   };
 
   setSourceRoot = ''
