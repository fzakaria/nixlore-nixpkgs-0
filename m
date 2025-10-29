From: "axolord" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mathpix-snipping-tool: 03.00.0072 -> 03.00.0138
Date: Wed, 29 Oct 2025 15:55:58 +0000
Message-ID: <456760.patch.9b1cbd93cb0a@nixpkgs.nixlore.dev>
In-Reply-To: <456760@nixpkgs.nixlore.dev>
References: <456760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456760/commits/9b1cbd93cb0a33f1a6775061ca9ef1574fdf5155
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathpix-snipping-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
index ff4205c90d4f..5f7f5d21dc10 100644
--- a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
+++ b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
@@ -5,11 +5,11 @@
 }:
 let
   pname = "mathpix-snipping-tool";
-  version = "03.00.0072";
+  version = "03.00.0138";
 
   src = fetchurl {
     url = "https://download.mathpix.com/linux/Mathpix_Snipping_Tool-x86_64.v${version}.AppImage";
-    sha256 = "1igg8wnshmg9f23qqw1gqb85h1aa3461c1n7dmgw6sn4lrrrh5ms";
+    sha256 = "sha256-29iLdrWxqLL7uRfHae8Mq+w9yaGtM9Y5vRLzYESgzBs=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
