From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] axis2: 1.8.2 -> 2.0.0
Date: Mon, 02 Mar 2026 00:34:21 +0000
Message-ID: <495664.patch.6aa17f8b58e8@nixpkgs.nixlore.dev>
In-Reply-To: <495664@nixpkgs.nixlore.dev>
References: <495664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495664/commits/6aa17f8b58e8d3485a1a3efaf5e919074a9abf34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/axis2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ax/axis2/package.nix b/pkgs/by-name/ax/axis2/package.nix
index 378656e036e3..897dd3d9c46f 100644
--- a/pkgs/by-name/ax/axis2/package.nix
+++ b/pkgs/by-name/ax/axis2/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "axis2";
-  version = "1.8.2";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "mirror://apache/axis/axis2/java/core/${finalAttrs.version}/axis2-${finalAttrs.version}-bin.zip";
-    hash = "sha256-oilPVFFpl3F61nVDxcYx/bc81FopS5fzoIdXzeP8brk=";
+    hash = "sha256-JDrrk1Giwi5Y95vGaiFDYpqpnXRYUxHBHjzRX/Q/1XA=";
   };
 
   nativeBuildInputs = [
