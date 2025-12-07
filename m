From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.torchtune: remove huggingface-hub optional deps
Date: Sun, 07 Dec 2025 20:03:06 +0000
Message-ID: <468769.patch.bb492bd39821@nixpkgs.nixlore.dev>
In-Reply-To: <468769@nixpkgs.nixlore.dev>
References: <468769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468769/commits/bb492bd398218ed4d6dc3f2b0501fa5565f36be3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchtune/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
index ce757924e984..4569f1815258 100644
--- a/pkgs/development/python-modules/torchtune/default.nix
+++ b/pkgs/development/python-modules/torchtune/default.nix
@@ -71,8 +71,7 @@ buildPythonPackage (finalAttrs: {
     # Not explicitly listed as requirements, but effectively imported at runtime
     torchao
     torchvision
-  ]
-  ++ huggingface-hub.optional-dependencies.hf_transfer;
+  ];
 
   pythonImportsCheck = [ "torchtune" ];
 
