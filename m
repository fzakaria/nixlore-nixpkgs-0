From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwebsockets: change source url for patches
Date: Fri, 23 Jan 2026 11:17:53 +0000
Message-ID: <483036.patch.0031f3044ac6@nixpkgs.nixlore.dev>
In-Reply-To: <483036@nixpkgs.nixlore.dev>
References: <483036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483036/commits/0031f3044ac6266d03e480414aa731b91d4eec07
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libwebsockets.org claims that AI bots turn it down and rejects to give away patches that makes custom cache builders to fail. Changing the location for github.com as it seems to be more stable
---
 pkgs/by-name/li/libwebsockets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwebsockets/package.nix b/pkgs/by-name/li/libwebsockets/package.nix
index 5fe60bd697ea..bce35531933e 100644
--- a/pkgs/by-name/li/libwebsockets/package.nix
+++ b/pkgs/by-name/li/libwebsockets/package.nix
@@ -25,12 +25,12 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchpatch {
       name = "CVE-2025-11677.patch";
-      url = "https://libwebsockets.org/git/libwebsockets/patch?id=2f082ec31261f556969160143ba94875d783971a";
+      url = "https://github.com/warmcat/libwebsockets/commit/2f082ec31261f556969160143ba94875d783971a.patch";
       hash = "sha256-FeiZAbr1kpt+YNjhi2gfG2A6nXKiSssMFRmlALaneu4=";
     })
     (fetchpatch {
       name = "CVE-2025-11678.patch";
-      url = "https://libwebsockets.org/git/libwebsockets/patch?id=2bb9598562b37c942ba5b04bcde3f7fdf66a9d3a";
+      url = "https://github.com/warmcat/libwebsockets/commit/2bb9598562b37c942ba5b04bcde3f7fdf66a9d3a.patch";
       hash = "sha256-1uQUkoMbK+3E/QYMIBLlBZypwHBIrWBtm+KIW07WRj8=";
     })
   ];
