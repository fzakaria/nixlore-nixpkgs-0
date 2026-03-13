From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantulum3: 0.9.2 -> 0.10.0
Date: Fri, 13 Mar 2026 00:14:13 +0000
Message-ID: <499416.patch.7346a8f55389@nixpkgs.nixlore.dev>
In-Reply-To: <499416@nixpkgs.nixlore.dev>
References: <499416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499416/commits/7346a8f553893538a19ebcb6f827a4e1dd612fc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantulum3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index 580b64bec41e..912aaa82c3d4 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -15,7 +15,7 @@
 }:
 let
   pname = "quantulum3";
-  version = "0.9.2";
+  version = "0.10.0";
 in
 buildPythonPackage {
   inherit version pname;
