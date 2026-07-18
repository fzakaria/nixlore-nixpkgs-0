From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-octagram: 0-unstable-2024-11-18 -> 0-unstable-2026-07-11
Date: Sat, 18 Jul 2026 14:03:54 +0000
Message-ID: <543244.patch.d05cbdbea987@nixpkgs.nixlore.dev>
In-Reply-To: <543244@nixpkgs.nixlore.dev>
References: <543244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543244/commits/d05cbdbea987b3770f95ebf16cd661cad16ce702
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-octagram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-octagram/package.nix b/pkgs/by-name/li/librime-octagram/package.nix
index fe6d0f30da8e..4df378a3f315 100644
--- a/pkgs/by-name/li/librime-octagram/package.nix
+++ b/pkgs/by-name/li/librime-octagram/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-octagram";
-  version = "0-unstable-2024-11-18";
+  version = "0-unstable-2026-07-11";
 
   src = fetchFromGitHub {
     owner = "lotem";
     repo = "librime-octagram";
-    rev = "dfcc15115788c828d9dd7b4bff68067d3ce2ffb8";
-    hash = "sha256-dgUsH10V87mEcX/k3N118qbKo3fKDFcS8inhS6p5bJc=";
+    rev = "c030e30e4df01a806841b64a438b55ec7b617b1f";
+    hash = "sha256-kjUsG9Qm29nBYl/G/7FvHKirOq298scKFmaXtZfrcss=";
   };
 
   installPhase = ''
