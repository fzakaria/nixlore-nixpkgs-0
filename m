From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upsies: 2026.10.14 -> 2026.11.30
Date: Fri, 11 Dec 2026 07:56:33 +0000
Message-ID: <600663.patch.548baf3a7de6@nixpkgs.nixlore.dev>
In-Reply-To: <600663@nixpkgs.nixlore.dev>
References: <600663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600663/commits/548baf3a7de64c2613c7c1d438bb8a47ea631195
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 1136ae4e3ae5..19b56b259bfb 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -18,14 +18,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "upsies";
-  version = "2026.10.14";
+  version = "2026.11.30";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "plotski";
     repo = "upsies";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TFJ+9N1c2Rfbh4Wkc94BaQvpqP5KGRd2yTsdY80ioD0=";
+    hash = "sha256-QD865eeBCqqD5tbpjXozpQ9FoUg70K3pwRwXLMvYE4Q=";
   };
 
   patches = [
