From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frozen-containers: 1.2.0-unstable-2026-10-09 -> 1.2.0-unstable-2026-11-08
Date: Sat, 14 Nov 2026 17:44:26 +0000
Message-ID: <588286.patch.9020a0028fb7@nixpkgs.nixlore.dev>
In-Reply-To: <588286@nixpkgs.nixlore.dev>
References: <588286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588286/commits/9020a0028fb75f10801397efddfa5aef1a86d8a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frozen-containers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frozen-containers/package.nix b/pkgs/by-name/fr/frozen-containers/package.nix
index 0936a837f158..4c82db096d64 100644
--- a/pkgs/by-name/fr/frozen-containers/package.nix
+++ b/pkgs/by-name/fr/frozen-containers/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "frozen-containers";
-  version = "1.2.0-unstable-2026-10-09";
+  version = "1.2.0-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "frozen";
-    rev = "d53e0a11578d56dc331dc267c2084d52bcdee1d9";
-    hash = "sha256-j/K8KbQKkucM0JYmXSTXRk/PcdlADpDeLzkWfyHq1q0=";
+    rev = "6791f856c7ff69010004e0a456af8ac43935ed80";
+    hash = "sha256-oVi3BLbQPl6+nVxX3zVJ3sHWtJ2EL5hr0ze+o2ki1ns=";
   };
 
   nativeBuildInputs = [ cmake ];
