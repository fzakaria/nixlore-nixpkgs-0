From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onvif-parsers: sync changelog with tag
Date: Sat, 15 Aug 2026 04:20:57 +0000
Message-ID: <552882.patch.e902d40b8b39@nixpkgs.nixlore.dev>
In-Reply-To: <552882@nixpkgs.nixlore.dev>
References: <552882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552882/commits/e902d40b8b3986cffcffcccff777259db87929d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-parsers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index ab5b0614a29d..3e0540b074ed 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Parsers for ONVIF events";
     homepage = "https://github.com/openvideolibs/onvif-parsers";
-    changelog = "https://github.com/openvideolibs/onvif-parsers/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/openvideolibs/onvif-parsers/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
