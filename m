From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-sn76489: 1.1.1 -> 1.1.5
Date: Sat, 17 Jan 2026 16:11:17 +0000
Message-ID: <481075.patch.8d1876b47a04@nixpkgs.nixlore.dev>
In-Reply-To: <481075@nixpkgs.nixlore.dev>
References: <481075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481075/commits/8d1876b47a04f526b677e04a50914a32817e29c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-sn76489/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 85fed2b6f135..972c0a30a45c 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -29,7 +29,7 @@
   enableVST2 ? false,
 }:
 let
-  version = "1.1.1";
+  version = "1.1.5";
 in
 stdenv.mkDerivation {
   pname = "socalabs-sn76489";
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     owner = "FigBug";
     repo = "SN76489";
     tag = "v${version}";
-    hash = "sha256-Dzv9qtUtuiQa2pc1TN9qyQWHP2pBU7bGXHZgALjKr3U=";
+    hash = "sha256-dQ697B0mhdIC0ltdY2EnErLNAGRKA6ARONX/kR3OLyI=";
     fetchSubmodules = true;
     preFetch = ''
       # can't clone using ssh
