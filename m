From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] jdom: use https for sources
Date: Wed, 04 Mar 2026 13:15:33 +0000
Message-ID: <496560.patch.d54ba9c576c7@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/d54ba9c576c745ace1d1372dd9c7cf5eeaa874c5
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/jd/jdom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jd/jdom/package.nix b/pkgs/by-name/jd/jdom/package.nix
index 2337d94d3c93..9c93b92375de 100644
--- a/pkgs/by-name/jd/jdom/package.nix
+++ b/pkgs/by-name/jd/jdom/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.0.6.1";
 
   src = fetchzip {
-    url = "http://www.jdom.org/dist/binary/jdom-${finalAttrs.version}.zip";
+    url = "https://www.jdom.org/dist/binary/jdom-${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-Y++mlO+7N5EU2NhRzLl5x5WXNqu/2tDO/NpNhfRegcg=";
   };
