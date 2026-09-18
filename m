From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qtpass: 1.8.1 -> 1.8.3
Date: Fri, 18 Sep 2026 22:13:47 +0000
Message-ID: <564728.patch.f57e41b44ba9@nixpkgs.nixlore.dev>
In-Reply-To: <564728@nixpkgs.nixlore.dev>
References: <564728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564728/commits/f57e41b44ba96e3bb89074087493e39b27c031fe
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/IJHack/QtPass/releases/tag/v1.8.3
---
 pkgs/by-name/qt/qtpass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index 7ebad9e3f1e1..af2d1694003c 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtpass";
-  version = "1.8.1";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "IJHack";
     repo = "QtPass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FDqRM7wMyxWBHWg5LYIlXoL4RAtx3wK45IIXn0Z4zXM=";
+    hash = "sha256-6PIQwMtz5Zv+BOmM4BsZwz1btgMsB2+hJieVGERjS6M=";
   };
 
   postPatch = ''
