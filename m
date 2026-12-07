From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/38] dnsmasq: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:14 +0000
Message-ID: <598990.patch.e3e15a71b1d7@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/e3e15a71b1d7112203cc92a7d5551628c9f42b9e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225814.yPNmFljRjxt2BTliT8rRJXv_1NrbEw__X4ihQzgV7e0@z>

---
 pkgs/by-name/dn/dnsmasq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index e757543b412a..60905a9809a2 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  nettle,
+  nettle_4,
   libidn2,
   libnetfilter_conntrack,
   nftables,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    nettle
+    nettle_4
     libidn2
   ]
   ++ lib.optionals dbusSupport [ dbus ]
