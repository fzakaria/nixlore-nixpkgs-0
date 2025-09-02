From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stamina: fix tests
Date: Tue, 02 Sep 2025 11:37:39 +0000
Message-ID: <439516.patch.abc4b609c758@nixpkgs.nixlore.dev>
In-Reply-To: <439516@nixpkgs.nixlore.dev>
References: <439516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439516/commits/abc4b609c758534d0953a796d4ba6222ff8aa044
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stamina/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index 7b764abe8bcb..d950dc96f58b 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -11,6 +11,7 @@
   typing-extensions,
 
   anyio,
+  dirty-equals,
   pytestCheckHook,
 }:
 
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     anyio
+    dirty-equals
   ];
 
   meta = with lib; {
