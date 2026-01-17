From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/65] python3Packages.azure-mgmt-reservations: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:27 +0000
Message-ID: <481065.patch.3c443af38532@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/3c443af38532b61231d324dfcb477c71bdcca760
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-reservations/default.nix       | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-reservations/default.nix b/pkgs/development/python-modules/azure-mgmt-reservations/default.nix
index b37871080857..57bc7b355bda 100644
--- a/pkgs/development/python-modules/azure-mgmt-reservations/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-reservations/default.nix
@@ -6,8 +6,6 @@
   msrest,
   azure-common,
   azure-mgmt-core,
-  typing-extensions,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -27,8 +25,7 @@ buildPythonPackage rec {
     msrest
     azure-common
     azure-mgmt-core
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   # has no tests
   doCheck = false;
