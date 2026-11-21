From: "Johannes Preiser" <jocraft2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] usdb-syncer: remove redundant build input
Date: Sat, 21 Nov 2026 17:25:23 +0000
Message-ID: <591384.patch.4db4d11ccf53@nixpkgs.nixlore.dev>
In-Reply-To: <591384@nixpkgs.nixlore.dev>
References: <591384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591384/commits/4db4d11ccf5393b835374f36b8f4aab5fed33831
X-GitHub-Login: JoCraft2010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usdb-syncer/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/us/usdb-syncer/package.nix b/pkgs/by-name/us/usdb-syncer/package.nix
index 539498e99271..7c7d5fa87b8f 100644
--- a/pkgs/by-name/us/usdb-syncer/package.nix
+++ b/pkgs/by-name/us/usdb-syncer/package.nix
@@ -52,7 +52,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    deno
     qt6.qtbase
     qt6.wrapQtAppsHook
   ];
