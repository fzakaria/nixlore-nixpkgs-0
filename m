From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] docbook5: use https for sources
Date: Wed, 04 Mar 2026 18:49:28 +0000
Message-ID: <496642.patch.428eb19a4295@nixpkgs.nixlore.dev>
In-Reply-To: <496642@nixpkgs.nixlore.dev>
References: <496642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496642/commits/428eb19a4295ea6f33704fd516b81ae5e0726232
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/do/docbook5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook5/package.nix b/pkgs/by-name/do/docbook5/package.nix
index d1148f26e285..173d9daacd14 100644
--- a/pkgs/by-name/do/docbook5/package.nix
+++ b/pkgs/by-name/do/docbook5/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "5.0.1";
 
   src = fetchurl {
-    url = "http://www.docbook.org/xml/${finalAttrs.version}/docbook-${finalAttrs.version}.zip";
+    url = "https://www.docbook.org/xml/${finalAttrs.version}/docbook-${finalAttrs.version}.zip";
     sha256 = "1iz3hq1lqgnshvlz4j9gvh4jy1ml74qf90vqf2ikbq0h4i2xzybs";
   };
 
