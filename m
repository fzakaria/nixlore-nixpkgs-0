From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upsies: 2026.08.09 -> 2026.10.14
Date: Thu, 15 Oct 2026 06:04:31 +0000
Message-ID: <574265.patch.c2ee97bee2c0@nixpkgs.nixlore.dev>
In-Reply-To: <574265@nixpkgs.nixlore.dev>
References: <574265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574265/commits/c2ee97bee2c04e240bcb5e6bc41e9c805120844c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index ea96d18e3552..1136ae4e3ae5 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -18,14 +18,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "upsies";
-  version = "2026.08.09";
+  version = "2026.10.14";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "plotski";
     repo = "upsies";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gM+kFerwULfco2BGryXIl97q87dMhjuToXEx3XHIyNw=";
+    hash = "sha256-TFJ+9N1c2Rfbh4Wkc94BaQvpqP5KGRd2yTsdY80ioD0=";
   };
 
   patches = [
