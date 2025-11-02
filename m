From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python313Packages.hass-nabucasa: add missing dependency
Date: Sun, 02 Nov 2025 20:06:55 +0000
Message-ID: <457894.patch.9b58e9be4705@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/9b58e9be47051fc55b3888c102dc925cb573cab5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 16b874cc9ce8..a5480e992abe 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -2,6 +2,7 @@
   lib,
   acme,
   aiohttp,
+  async-timeout,
   atomicwrites-homeassistant,
   attrs,
   buildPythonPackage,
@@ -57,6 +58,7 @@ buildPythonPackage rec {
   dependencies = [
     acme
     aiohttp
+    async-timeout
     atomicwrites-homeassistant
     attrs
     ciso8601
