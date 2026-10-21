From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.0.6 -> 5.0.8
Date: Wed, 21 Oct 2026 22:58:19 +0000
Message-ID: <577091.patch.270918dc9d98@nixpkgs.nixlore.dev>
In-Reply-To: <577091@nixpkgs.nixlore.dev>
References: <577091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577091/commits/270918dc9d987a553389fabac917410f3d285e61
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://doc.powerdns.com/authoritative/changelog/5.0.html#change-5.0.8
---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index bdb6b91b564f..8c2310907a2d 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.0.6";
+  version = "5.0.8";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-1A3UngrHAaOwIZnq8VwWleOANTX8kOUbbbFJVip7npE=";
+    hash = "sha256-bIO7CRFXhsCJ7f4reCBY62z2vUhbiwzSJRvviZMDcFI=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
