From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 4.9.14 -> 4.9.15
Date: Thu, 21 May 2026 10:00:59 +0000
Message-ID: <522602.patch.99f1e5d31f8e@nixpkgs.nixlore.dev>
In-Reply-To: <522602@nixpkgs.nixlore.dev>
References: <522602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522602/commits/99f1e5d31f8e5c43aeabafb84fd41b33f6f6b105
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Other version than in unstable
---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index 4766a32b6a61..429f9c2c5ce5 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "4.9.14";
+  version = "4.9.15";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-4l9Qmv6Sx2HU6SUBl2TNXZ0W3zl7zzubmfhpVdvRN74=";
+    hash = "sha256-c/txmcNrLP266EtyxNdcoTSyQTPQm8Fv8i/ULGkgEX4=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
