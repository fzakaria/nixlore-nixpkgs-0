From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/65] python3Packages.python-miio: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:59 +0000
Message-ID: <481065.patch.65ae69320d0d@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/65ae69320d0d52f47565ae462b103ef7fca7a52d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-miio/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
index 12b8e76d37a9..0deb0563e8b5 100644
--- a/pkgs/development/python-modules/python-miio/default.nix
+++ b/pkgs/development/python-modules/python-miio/default.nix
@@ -11,14 +11,12 @@
   defusedxml,
   fetchPypi,
   fetchpatch,
-  importlib-metadata,
   micloud,
   netifaces,
   poetry-core,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   pytz,
   pyyaml,
   tqdm,
@@ -67,8 +65,7 @@ buildPythonPackage rec {
     pyyaml
     tqdm
     zeroconf
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
