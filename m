From: "toastyyyxd" <contact@toastyx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprime: fix source url
Date: Sun, 13 Sep 2026 12:02:20 +0000
Message-ID: <562866.patch.6dbd50ca470d@nixpkgs.nixlore.dev>
In-Reply-To: <562866@nixpkgs.nixlore.dev>
References: <562866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562866/commits/6dbd50ca470d2e175cbf419a3e3f0c62922a6a22
X-GitHub-Login: toastyyyxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download.mersenne.ca link yields 404 now, so use www.mersenne.org instead.
---
 pkgs/by-name/mp/mprime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index e059e845eff1..b490aa0dbc27 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "31.04b02";
 
   src = fetchzip {
-    url = "https://download.mersenne.ca/gimps/v31/31.04/p95v${
+    url = "https://www.mersenne.org/download/software/v31/31.04/p95v${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }.source.zip";
     hash = "sha256-W8ic709bgm9KbVxe1fvIEC8J8LrwwMfAajX1bKhv6EM=";
