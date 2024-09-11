From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] python3Packages.qubes-imgconverter: init
Date: Wed, 11 Sep 2024 15:55:37 +0000
Message-ID: <341215.patch.91fdda431c36@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/91fdda431c3610b0cb6e7b8c0cbe5aba6e952a77
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2621d3bb1e7b..49a5a2df31b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13289,6 +13289,11 @@ self: super: with self; {
     withPython = true;
   }).pythonModule;
 
+  qubes-imgconverter = (pkgs.qubes-linux-utils.override {
+    inherit python;
+    withPython = true;
+  }).imgconverter;
+
   qudida = callPackage ../development/python-modules/qudida { };
 
   querystring-parser = callPackage ../development/python-modules/querystring-parser { };
