From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logisim-evolution: 5.0.0 -> 5.1.0
Date: Wed, 02 Dec 2026 01:32:18 +0000
Message-ID: <596368.patch.460ea71e494e@nixpkgs.nixlore.dev>
In-Reply-To: <596368@nixpkgs.nixlore.dev>
References: <596368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596368/commits/460ea71e494e792cba0eccb8217f6b4e1ae0b644
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ba4a1cee3f3d52a931fdfa3b99fe5f8260da71d)
---
 pkgs/by-name/lo/logisim-evolution/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
index 06d7eb3bd8d4..720e85416501 100644
--- a/pkgs/by-name/lo/logisim-evolution/package.nix
+++ b/pkgs/by-name/lo/logisim-evolution/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logisim-evolution";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchurl {
     url = "${repourl}/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
-    hash = "sha256-azaOiUdCwEzIOqmDD4abyrAZDt5N9DrW/s24mzojpBw=";
+    hash = "sha256-H1kWvrt5JgAjYSfY3jRw71+7Gli2aYQ+Y/S1KhbfSPU=";
   };
   dontUnpack = true;
 
