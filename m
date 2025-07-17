From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plover.dev: 4.0.2 -> 4.0.3
Date: Thu, 17 Jul 2025 11:47:08 +0000
Message-ID: <426075.patch.092d6f2f9557@nixpkgs.nixlore.dev>
In-Reply-To: <426075@nixpkgs.nixlore.dev>
References: <426075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426075/commits/092d6f2f95570cfe7603268d1e94128dbfe470d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 007cb55caf02..00511b7a3710 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -13,7 +13,7 @@
     with python3Packages;
     mkDerivationWith buildPythonPackage rec {
       pname = "plover";
-      version = "4.0.2";
+      version = "4.0.3";
       format = "setuptools";
 
       meta = with lib; {
@@ -30,7 +30,7 @@
         owner = "openstenoproject";
         repo = "plover";
         tag = "v${version}";
-        sha256 = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
+        sha256 = "sha256-lISLP0xVAUUnPdaTSVXFvjHsBSip82Iz3TK981uf+zQ=";
       };
 
       # I'm not sure why we don't find PyQt5 here but there's a similar
