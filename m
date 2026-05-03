From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] gatsby-cli: fix changelog
Date: Sun, 03 May 2026 09:50:51 +0000
Message-ID: <516067.patch.1de2aa63e469@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/1de2aa63e469dca3896e694a667a6851ead39418
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`@` didn't need to be escaped
---
 pkgs/by-name/ga/gatsby-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gatsby-cli/package.nix b/pkgs/by-name/ga/gatsby-cli/package.nix
index e1c51dd128fb..5b1ee7c1e0a7 100644
--- a/pkgs/by-name/ga/gatsby-cli/package.nix
+++ b/pkgs/by-name/ga/gatsby-cli/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/gatsbyjs/gatsby/releases/tag/gatsby%2540${finalAttrs.version}";
+    changelog = "https://github.com/gatsbyjs/gatsby/releases/tag/gatsby@${finalAttrs.version}";
     description = "The Gatsby command line interface";
     homepage = "https://github.com/gatsbyjs/gatsby/tree/master/packages/gatsby-cli#readme";
     license = lib.licenses.mit;
