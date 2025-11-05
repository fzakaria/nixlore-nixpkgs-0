From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchcrepe: add missing torchcodec dependency
Date: Wed, 05 Nov 2025 20:43:17 +0000
Message-ID: <458936.patch.310cc0bc49c1@nixpkgs.nixlore.dev>
In-Reply-To: <458936@nixpkgs.nixlore.dev>
References: <458936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458936/commits/310cc0bc49c16fb05db001c1bc36d24f466675c4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchcrepe/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchcrepe/default.nix b/pkgs/development/python-modules/torchcrepe/default.nix
index d9b188064e72..7872ba143028 100644
--- a/pkgs/development/python-modules/torchcrepe/default.nix
+++ b/pkgs/development/python-modules/torchcrepe/default.nix
@@ -12,6 +12,7 @@
   scipy,
   torch,
   torchaudio,
+  torchcodec,
   tqdm,
 
   # tests
@@ -39,6 +40,7 @@ buildPythonPackage {
     scipy
     torch
     torchaudio
+    torchcodec
     tqdm
   ];
 
