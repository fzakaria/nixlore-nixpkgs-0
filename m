From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.onnxruntime: remove commented dependencies
Date: Tue, 26 Aug 2025 22:14:07 +0000
Message-ID: <437307.patch.a3b8cc13e02e@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307/commits/a3b8cc13e02e5304d0f46531ec01fadcbeb2bbce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxruntime/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index d8bdbe5c240b..dbd2db24232b 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -74,11 +74,8 @@ buildPythonPackage {
 
   dependencies = [
     coloredlogs
-    # flatbuffers
     numpy
     packaging
-    # protobuf
-    # sympy
   ];
 
   meta = onnxruntime.meta;
