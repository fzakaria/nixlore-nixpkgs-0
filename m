From: =?utf-8?q?Nam_Kh=C3=A1nh?= <102988626+IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logisim-evolution: 3.9.0 -> 4.0.0
Date: Thu, 23 Oct 2025 14:55:13 +0000
Message-ID: <454934.patch.50fccc29d7d8@nixpkgs.nixlore.dev>
In-Reply-To: <454934@nixpkgs.nixlore.dev>
References: <454934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454934/commits/50fccc29d7d8da11de205a3815b916642cbc9c57
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logisim-evolution/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
index 07a6dde8c7fa..864539c8750e 100644
--- a/pkgs/by-name/lo/logisim-evolution/package.nix
+++ b/pkgs/by-name/lo/logisim-evolution/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logisim-evolution";
-  version = "3.9.0";
+  version = "4.0.0";
 
   src = fetchurl {
     url = "https://github.com/logisim-evolution/logisim-evolution/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
-    hash = "sha256-QxU1h6LKzWy25wtXgEufPT0KsIsLhrKnq9CRcS4Mlzc=";
+    hash = "sha256-aZ+VekHVLAtPy8KJmhWpGC6RwZBui31lNCCABDhxYfQ=";
   };
   dontUnpack = true;
 
