From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.0.8 -> 5.0.10
Date: Sun, 29 Nov 2026 23:56:20 +0000
Message-ID: <595299.patch.b2c83066465e@nixpkgs.nixlore.dev>
In-Reply-To: <595299@nixpkgs.nixlore.dev>
References: <595299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595299/commits/b2c83066465e791cd8c5e063e0c4c6c9b821ce2c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://doc.powerdns.com/authoritative/changelog/5.0.html#change-5.0.10
---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index 8c2310907a2d..374db9de5fa6 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.0.8";
+  version = "5.0.10";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-bIO7CRFXhsCJ7f4reCBY62z2vUhbiwzSJRvviZMDcFI=";
+    hash = "sha256-oFs95fk0c4nWxEXUYwGCazHeaXvbz7Bo/s1aBEK/Fcw=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
