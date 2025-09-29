From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pdns: 5.0.0 -> 5.0.2
Date: Mon, 29 Sep 2025 23:24:27 +0000
Message-ID: <447341.patch.9ec53f7e3e2d@nixpkgs.nixlore.dev>
In-Reply-To: <447341@nixpkgs.nixlore.dev>
References: <447341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447341/commits/9ec53f7e3e2d20b26157ad78db1b8b21b8f814c1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index 6f125cb1c035..9a0ea3f37d70 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.0.0";
+  version = "5.0.2";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-DczjVdl6mazvwdRdY8EX2VIUmGfceYMjb378ngQbCjA=";
+    hash = "sha256-02Dh+hJ6VipK0P9kiu9Wr3a2eDEcZVOn9wNGd0OKCF0=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
