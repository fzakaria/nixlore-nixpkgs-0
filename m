From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] linja-pi-pu-lukin: add `0-` prefix to `unstable-` version
Date: Mon, 02 Mar 2026 05:54:33 +0000
Message-ID: <495715.patch.1c642edd5628@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/1c642edd5628c30c10181f780c629e546ffb54ee
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linja-pi-pu-lukin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
index 98d0ff97a165..26d518987fef 100644
--- a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
+++ b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "linja-pi-pu-lukin";
-  version = "unstable-2021-10-29";
+  version = "0-unstable-2021-10-29";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20211029000000/https://jansa-tp.github.io/linja-pi-pu-lukin/PuLukin.otf";
