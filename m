From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtp-mount: 0.5.0 -> 0.6.0
Date: Fri, 20 Nov 2026 12:59:11 +0000
Message-ID: <590848.patch.a83adcccc887@nixpkgs.nixlore.dev>
In-Reply-To: <590848@nixpkgs.nixlore.dev>
References: <590848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590848/commits/a83adcccc887f99efc6b26c1da8223fdc6a10d2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtp-mount/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mt/mtp-mount/package.nix b/pkgs/by-name/mt/mtp-mount/package.nix
index 1d99c9c12f56..608e6fa27b0b 100644
--- a/pkgs/by-name/mt/mtp-mount/package.nix
+++ b/pkgs/by-name/mt/mtp-mount/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mtp-mount";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vdavid";
     repo = "mtp-mount";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RxLFqonT+j1B9yyb7cQuoeFqtDAv26rqf5MI3x/v2iM=";
+    hash = "sha256-SRB1fc7dqgY7jdpVYAnoEiH+MToQb0E1F93eHbduW1o=";
   };
 
-  cargoHash = "sha256-4aUbMWeCbWoLJaqtANUjts0hXoe1HR85M0I75niHmqQ=";
+  cargoHash = "sha256-DHevvcyP2yNIDFPnVsyothGfdum2e3F73KGHjyqgf38=";
 
   nativeBuildInputs = [ pkg-config ];
 
