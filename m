From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hylafaxplus: 7.0.11 -> 7.0.12
Date: Wed, 25 Nov 2026 12:44:42 +0000
Message-ID: <593046.patch.0d6a4e0832a8@nixpkgs.nixlore.dev>
In-Reply-To: <593046@nixpkgs.nixlore.dev>
References: <593046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593046/commits/0d6a4e0832a8708f4d28f849938944a27d4b70fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hylafaxplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hylafaxplus/package.nix b/pkgs/by-name/hy/hylafaxplus/package.nix
index c0fc6541bc83..c9e5e42949a2 100644
--- a/pkgs/by-name/hy/hylafaxplus/package.nix
+++ b/pkgs/by-name/hy/hylafaxplus/package.nix
@@ -64,10 +64,10 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hylafaxplus";
-  version = "7.0.11";
+  version = "7.0.12";
   src = fetchurl {
     url = "mirror://sourceforge/hylafax/hylafax-${finalAttrs.version}.tar.gz";
-    hash = "sha512-JRuJdE17VBrlhVz5GBc2dKBtwzPjljeropcug0bsRvO/8SJvP5PzIP5gbBLpMQKGb77SNp2iNCCOroBOUOn57A==";
+    hash = "sha512-V76xgWUdVwy75+YNBdNwF/TTQ4v7bomC5KUJ/HDrgBvpKXVYlrIKQYP3mOuaBS9DRpwe6PAthAvgm6xGfcj9og==";
   };
   patches = [
     # adjust configure check to work with libtiff > 4.1
