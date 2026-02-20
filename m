From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.0.2 -> 5.0.3
Date: Fri, 20 Feb 2026 12:47:04 +0000
Message-ID: <492449.patch.abde0ff61030@nixpkgs.nixlore.dev>
In-Reply-To: <492449@nixpkgs.nixlore.dev>
References: <492449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492449/commits/abde0ff61030288ac455f09b81cf14a1c3221383
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index e691e76e963b..f46aa1021013 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-02Dh+hJ6VipK0P9kiu9Wr3a2eDEcZVOn9wNGd0OKCF0=";
+    hash = "sha256-7DEgUBlQp3LHhcYA9Zno9NcR9wOgLL0b7ELtwaBfgcw=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
