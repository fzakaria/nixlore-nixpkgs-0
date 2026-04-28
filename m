From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdataset: fix meta.changelog
Date: Tue, 28 Apr 2026 02:23:06 +0000
Message-ID: <514286.patch.2b4c001742d1@nixpkgs.nixlore.dev>
In-Reply-To: <514286@nixpkgs.nixlore.dev>
References: <514286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514286/commits/2b4c001742d1148f9950a24cf534d0fc39c33206
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webdataset/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webdataset/default.nix b/pkgs/development/python-modules/webdataset/default.nix
index 7ffca832322f..6181ad8291f5 100644
--- a/pkgs/development/python-modules/webdataset/default.nix
+++ b/pkgs/development/python-modules/webdataset/default.nix
@@ -20,7 +20,7 @@
   torch,
   torchvision,
 }:
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "webdataset";
   version = "1.0.2";
   pyproject = true;
@@ -80,7 +80,6 @@ buildPythonPackage rec {
     description = "High-performance Python-based I/O system for large (and small) deep learning problems, with strong support for PyTorch";
     mainProgram = "widsindex";
     homepage = "https://github.com/webdataset/webdataset";
-    changelog = "https://github.com/webdataset/webdataset/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ iynaix ];
   };
