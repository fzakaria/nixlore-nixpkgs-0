From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvas-scanner: 23.52.13 -> 23.53.1
Date: Tue, 08 Dec 2026 17:53:09 +0000
Message-ID: <599509.patch.c54edafbac86@nixpkgs.nixlore.dev>
In-Reply-To: <599509@nixpkgs.nixlore.dev>
References: <599509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599509/commits/c54edafbac861dffa4e400471e82ecebfec9544f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvas-scanner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvas-scanner/package.nix b/pkgs/by-name/op/openvas-scanner/package.nix
index 756e02c1c6a6..8dc37b073a22 100644
--- a/pkgs/by-name/op/openvas-scanner/package.nix
+++ b/pkgs/by-name/op/openvas-scanner/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvas-scanner";
-  version = "23.52.13";
+  version = "23.53.1";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "openvas-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iMVeotlbOa3OnD1aIF1v8Hp4O13myf+ZoBYqz9ngvjU=";
+    hash = "sha256-Xt0TLniNcYJQSBzoD/MK1r2zEaY39cesB6JSYgPf2R4=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=sign-compare";
