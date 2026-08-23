From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openterface-qt: 0.5.30 -> 0.5.31
Date: Sun, 23 Aug 2026 21:11:46 +0000
Message-ID: <555857.patch.7f5d9ff5fde3@nixpkgs.nixlore.dev>
In-Reply-To: <555857@nixpkgs.nixlore.dev>
References: <555857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555857/commits/7f5d9ff5fde3c1524d8d546aa6e1327a3268118c
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openterface-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
index 37b904b2fc09..c8d1ac14df6e 100644
--- a/pkgs/by-name/op/openterface-qt/package.nix
+++ b/pkgs/by-name/op/openterface-qt/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "openterface-qt";
-  version = "0.5.30";
+  version = "0.5.31";
 
   src = fetchFromGitHub {
     owner = "TechxArtisanStudio";
     repo = "Openterface_QT";
     tag = "${finalAttrs.version}";
-    hash = "sha256-7ZgdAEQXy9QS7hRzrHOQEuimllRQ4w+u1/3DWXB3jUc=";
+    hash = "sha256-K8MHBKtjVV+Mi6L2emG958T3bWDW28ba1Lx5kQOT8I8=";
   };
 
   nativeBuildInputs = [
