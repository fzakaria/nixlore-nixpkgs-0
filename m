From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.traittypes: 0.2.1-unstable-2020-07-17 -> 0.2.1
Date: Wed, 24 Sep 2025 06:05:19 +0000
Message-ID: <445719.patch.e6d82ca55a6c@nixpkgs.nixlore.dev>
In-Reply-To: <445719@nixpkgs.nixlore.dev>
References: <445719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445719/commits/e6d82ca55a6ca80f0cfb03ef0233bc61f6e16128
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traittypes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
index bcd7ed2dfe20..7b8625fb4d66 100644
--- a/pkgs/development/python-modules/traittypes/default.nix
+++ b/pkgs/development/python-modules/traittypes/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "traittypes";
-  version = "0.2.1-unstable-2020-07-17";
+  version = "0.2.1";
   pyproject = true;
 
   disabled = isPy27;
