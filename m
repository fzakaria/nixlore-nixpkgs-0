From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchtitan: make test dependency on triton explicit
Date: Wed, 03 Jun 2026 08:54:03 +0000
Message-ID: <527483.patch.6845478adea5@nixpkgs.nixlore.dev>
In-Reply-To: <527483@nixpkgs.nixlore.dev>
References: <527483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527483/commits/6845478adea57714422a6658879e5cb5907989ee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchtitan/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index 44bb493de581..e7e16da4040f 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -22,6 +22,7 @@
   # tests
   pytestCheckHook,
   tomli-w,
+  triton,
   writableTmpDirAsHomeHook,
 }:
 
@@ -60,6 +61,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     tomli-w
     transformers
+    triton
     writableTmpDirAsHomeHook
   ];
 
