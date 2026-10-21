From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.1.4 -> 5.1.5
Date: Wed, 21 Oct 2026 12:26:14 +0000
Message-ID: <576814.patch.8e4834d94b3e@nixpkgs.nixlore.dev>
In-Reply-To: <576814@nixpkgs.nixlore.dev>
References: <576814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576814/commits/8e4834d94b3e78f031c44540d869ebd56c033159
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index 5372e01f8b9c..c6c3c8f03824 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -27,11 +27,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.1.4";
+  version = "5.1.5";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-+KEO2/YOSdjBYOkxIZidXrza2DjQ4LdH8m736J/SIMA=";
+    hash = "sha256-e2cGU8zXK+MNlzu900nEUFvtobh7hCr3AqNB+mg3+Ko=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
