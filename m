From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logisim-evolution: 5.0.0 -> 5.1.0
Date: Sun, 29 Nov 2026 20:58:34 +0000
Message-ID: <595220.patch.2ba4a1cee3f3@nixpkgs.nixlore.dev>
In-Reply-To: <595220@nixpkgs.nixlore.dev>
References: <595220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595220/commits/2ba4a1cee3f3d52a931fdfa3b99fe5f8260da71d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
