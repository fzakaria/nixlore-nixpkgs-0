From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/47] python3Packages.skytemple-ssb-debugger: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:41 +0000
Message-ID: <481668.patch.fc23686a5e20@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/fc23686a5e20bd09ab1f0d3475715c3c9d76cd2b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skytemple-ssb-debugger/default.nix        | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/skytemple-ssb-debugger/default.nix b/pkgs/development/python-modules/skytemple-ssb-debugger/default.nix
index c840f7744058..469f9b1587aa 100644
--- a/pkgs/development/python-modules/skytemple-ssb-debugger/default.nix
+++ b/pkgs/development/python-modules/skytemple-ssb-debugger/default.nix
@@ -6,7 +6,6 @@
   gobject-introspection,
   gtk3,
   gtksourceview4,
-  importlib-metadata,
   lib,
   ndspy,
   nest-asyncio,
@@ -14,7 +13,6 @@
   pycairo,
   pygobject3,
   pygtkspellcheck,
-  pythonOlder,
   range-typed-integers,
   skytemple-files,
   skytemple-icons,
@@ -56,8 +54,7 @@ buildPythonPackage rec {
     skytemple-files
     skytemple-icons
     skytemple-ssb-emulator
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   doCheck = false; # requires Pokémon Mystery Dungeon ROM
   pythonImportsCheck = [ "skytemple_ssb_debugger" ];
