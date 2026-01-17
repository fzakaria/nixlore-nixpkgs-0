From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/65] python3Packages.azure-mgmt-batchai: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:24 +0000
Message-ID: <481065.patch.bf80beaebecb@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/bf80beaebecb887de492e909ce03ef087b0cba43
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-batchai/default.nix            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-batchai/default.nix b/pkgs/development/python-modules/azure-mgmt-batchai/default.nix
index ff366fa7286c..1525ea2b7118 100644
--- a/pkgs/development/python-modules/azure-mgmt-batchai/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-batchai/default.nix
@@ -5,8 +5,6 @@
   azure-common,
   azure-mgmt-core,
   isodate,
-  pythonOlder,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -24,8 +22,7 @@ buildPythonPackage rec {
     isodate
     azure-common
     azure-mgmt-core
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   pythonNamespaces = [ "azure.mgmt" ];
 
