From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logisim-evolution: 4.1.0 -> 5.0.0
Date: Fri, 16 Oct 2026 22:18:39 +0000
Message-ID: <575009.patch.b94867a3d662@nixpkgs.nixlore.dev>
In-Reply-To: <575009@nixpkgs.nixlore.dev>
References: <575009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575009/commits/b94867a3d662f73aba296b22b08680725f2d0559
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/logisim-evolution/logisim-evolution/releases/tag/v5.0.0
---
 pkgs/by-name/lo/logisim-evolution/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
index b51f73cfb6f4..06d7eb3bd8d4 100644
--- a/pkgs/by-name/lo/logisim-evolution/package.nix
+++ b/pkgs/by-name/lo/logisim-evolution/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logisim-evolution";
-  version = "4.1.0";
+  version = "5.0.0";
 
   src = fetchurl {
     url = "${repourl}/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
-    hash = "sha256-/mOGoyF6WRvMMRpO2knh9Do4m0md09D29A80T8hfJXc=";
+    hash = "sha256-azaOiUdCwEzIOqmDD4abyrAZDt5N9DrW/s24mzojpBw=";
   };
   dontUnpack = true;
 
