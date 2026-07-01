From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pylance: add missing psutil to test dependencies
Date: Wed, 01 Jul 2026 15:04:15 +0000
Message-ID: <537458.patch.55456f1c1508@nixpkgs.nixlore.dev>
In-Reply-To: <537458@nixpkgs.nixlore.dev>
References: <537458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537458/commits/55456f1c1508be1487d6b9074b7e1fe04864a8dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylance/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index c2e27186d9d9..152d0ed0bcc0 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -28,6 +28,7 @@
   pandas,
   pillow,
   polars,
+  psutil,
   pytestCheckHook,
   tqdm,
 }:
@@ -94,6 +95,7 @@ buildPythonPackage (finalAttrs: {
     pandas
     pillow
     polars
+    psutil
     pytestCheckHook
     tqdm
   ]
