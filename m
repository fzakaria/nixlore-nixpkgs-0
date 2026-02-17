From: "Ricardo Correia" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook5: fix url
Date: Tue, 17 Feb 2026 21:16:06 +0000
Message-ID: <491506.patch.a93df8d82362@nixpkgs.nixlore.dev>
In-Reply-To: <491506@nixpkgs.nixlore.dev>
References: <491506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491506/commits/a93df8d8236208314dbe34bbea344135d2737bce
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook5/package.nix b/pkgs/by-name/do/docbook5/package.nix
index d1148f26e285..0e635d508630 100644
--- a/pkgs/by-name/do/docbook5/package.nix
+++ b/pkgs/by-name/do/docbook5/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "5.0.1";
 
   src = fetchurl {
-    url = "http://www.docbook.org/xml/${finalAttrs.version}/docbook-${finalAttrs.version}.zip";
+    url = "https://archive.docbook.org/xml/${finalAttrs.version}/docbook-${finalAttrs.version}.zip";
     sha256 = "1iz3hq1lqgnshvlz4j9gvh4jy1ml74qf90vqf2ikbq0h4i2xzybs";
   };
 
