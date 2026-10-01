From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.image-go-nord: fix license
Date: Thu, 01 Oct 2026 18:36:36 +0000
Message-ID: <569121.patch.17a5300d88be@nixpkgs.nixlore.dev>
In-Reply-To: <569121@nixpkgs.nixlore.dev>
References: <569121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569121/commits/17a5300d88be0e08c2b233ac8c006f83d566c076
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/image-go-nord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/image-go-nord/default.nix b/pkgs/development/python-modules/image-go-nord/default.nix
index f37969317106..c01936c1ce60 100644
--- a/pkgs/development/python-modules/image-go-nord/default.nix
+++ b/pkgs/development/python-modules/image-go-nord/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     description = "Tool that can convert rgb images to nordtheme palette";
     homepage = "https://github.com/Schrodinger-Hat/ImageGoNord-pip";
     changelog = "https://github.com/Schroedinger-Hat/ImageGoNord-pip/releases/tag/v${version}";
-    license = lib.licenses.mit;
+    license = lib.licenses.agpl3Only;
     maintainers = [ ];
   };
 }
