From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xformers: enable __structuredAttrs
Date: Fri, 04 Sep 2026 08:41:05 +0000
Message-ID: <559802.patch.42dacc78b16f@nixpkgs.nixlore.dev>
In-Reply-To: <559802@nixpkgs.nixlore.dev>
References: <559802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559802/commits/42dacc78b16f5d07f91d0f52f61e7b717c939abe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xformers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index d46224e0502b..cb8367dff962 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "xformers";
   version = "0.0.35";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
