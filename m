From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: 3.2 -> 3.3
Date: Thu, 18 Sep 2025 21:20:52 +0000
Message-ID: <444134.patch.7865b87f9a9a@nixpkgs.nixlore.dev>
In-Reply-To: <444134@nixpkgs.nixlore.dev>
References: <444134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444134/commits/7865b87f9a9ad58ac42b4cf036552ba1edd4920f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visidata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
index ef923e097cd0..2af3d4c830a8 100644
--- a/pkgs/by-name/vi/visidata/package.nix
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "visidata";
-  version = "3.2";
+  version = "3.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "saulpw";
     repo = "visidata";
     rev = "v${version}";
-    hash = "sha256-kOg9OypWNGStNYFctPIwzVa1CsZBySY2IpA3eDrS7eY=";
+    hash = "sha256-y+HqRww/Fm+YeiNYH0a2TcUYOc72qL+9tC0PRudptrA=";
   };
 
   propagatedBuildInputs =
