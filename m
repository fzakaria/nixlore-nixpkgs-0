From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orbit: 1.5 -> 1.6
Date: Mon, 13 Apr 2026 20:49:30 +0000
Message-ID: <509729.patch.ad51eca16e09@nixpkgs.nixlore.dev>
In-Reply-To: <509729@nixpkgs.nixlore.dev>
References: <509729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509729/commits/ad51eca16e09b8a2fbee903a918f8d3358fedf2a
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orbit/package.nix b/pkgs/by-name/or/orbit/package.nix
index bc3f6cef3336..366f50f00092 100644
--- a/pkgs/by-name/or/orbit/package.nix
+++ b/pkgs/by-name/or/orbit/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "orbit";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Orbit/releases/download/v${finalAttrs.version}/Orbit.dmg";
-    hash = "sha256-SNwJGUbV6BPmObmMsAui9qXwOPkGheVJ4Ezy6C0Ozpg=";
+    hash = "sha256-5SHMfufwQgR5u008Ws4qNT5x5Owb4qCO+bKijnfu0YA=";
   };
 
   nativeBuildInputs = [ undmg ];
