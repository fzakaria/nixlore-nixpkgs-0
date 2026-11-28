From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvas-scanner: 23.52.12 -> 23.52.13
Date: Sat, 28 Nov 2026 23:01:58 +0000
Message-ID: <594770.patch.2e4108355abf@nixpkgs.nixlore.dev>
In-Reply-To: <594770@nixpkgs.nixlore.dev>
References: <594770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594770/commits/2e4108355abfade76c6eeca61c5af092a8539878
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvas-scanner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvas-scanner/package.nix b/pkgs/by-name/op/openvas-scanner/package.nix
index fb03c22a9d8d..756e02c1c6a6 100644
--- a/pkgs/by-name/op/openvas-scanner/package.nix
+++ b/pkgs/by-name/op/openvas-scanner/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvas-scanner";
-  version = "23.52.12";
+  version = "23.52.13";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "openvas-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7rbzJdE1Jjc2qB9mtOnjUbyEiBtZsDkJIOEUxsT+3Qk=";
+    hash = "sha256-iMVeotlbOa3OnD1aIF1v8Hp4O13myf+ZoBYqz9ngvjU=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=sign-compare";
