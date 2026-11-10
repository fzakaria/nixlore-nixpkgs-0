From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stashcat: 6.57.0 -> 6.58.0
Date: Tue, 10 Nov 2026 08:00:44 +0000
Message-ID: <585983.patch.ec384e4e1b3c@nixpkgs.nixlore.dev>
In-Reply-To: <585983@nixpkgs.nixlore.dev>
References: <585983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585983/commits/ec384e4e1b3c87064aad62dc6a2d04dbd1ea2abe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stashcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stashcat/package.nix b/pkgs/by-name/st/stashcat/package.nix
index 55fa2da9f91b..ec78df9cbf8c 100644
--- a/pkgs/by-name/st/stashcat/package.nix
+++ b/pkgs/by-name/st/stashcat/package.nix
@@ -24,11 +24,11 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "stashcat";
-  version = "6.57.0";
+  version = "6.58.0";
 
   src = fetchurl {
     url = "http://deb.stashcat.com/repo01/dists/stashcat-dc/main/binary-amd64/stashcat-dc/${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
-    hash = "sha512-fdGHMOgyTZuLdeEU0xE257puGGjQAz0KWyDYsVlV5H9/X8Tsj4KjJcBwNVXtKyCScIpXfUumYgijREwyrbXCzQ==";
+    hash = "sha512-4F9MqP8dOG+S6nJEORVFL4vY8Hv/AnjhDlP7EiC5xuhox48Mv6uhXqR9aZSzmNxkOG7V/JSrNa6gwg0lv0L4NA==";
   };
 
   strictDeps = true;
