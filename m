From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tidalapi: 0.8.9 -> 0.8.10
Date: Fri, 19 Dec 2025 09:30:08 +0000
Message-ID: <472323.patch.358cbe1f416c@nixpkgs.nixlore.dev>
In-Reply-To: <472323@nixpkgs.nixlore.dev>
References: <472323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472323/commits/358cbe1f416c453dedb0e1aeb1c854bfcb9963cc
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/EbbLabs/python-tidal/releases/tag/v0.8.10
Diff: https://github.com/EbbLabs/python-tidal/compare/v0.8.9...v0.8.10
---
 pkgs/development/python-modules/tidalapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 98f9a9c4433e..25d3858801a9 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage rec {
   pname = "tidalapi";
-  version = "0.8.9";
+  version = "0.8.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EbbLabs";
     repo = "python-tidal";
     tag = "v${version}";
-    hash = "sha256-ZYpG3cZielq5Kh3jANOrkUV1K6jwd9LzQfwTjqd4LLw=";
+    hash = "sha256-hqtTe/KIGds01udMKoH5xXnoEe17FuOXLvWtp1yvJ2c=";
   };
 
   build-system = [
