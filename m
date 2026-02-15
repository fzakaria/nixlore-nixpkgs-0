From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ts-warp: 1.5.8 -> 1.5.11
Date: Sun, 15 Feb 2026 15:18:28 +0000
Message-ID: <490712.patch.3cb435e5dc9d@nixpkgs.nixlore.dev>
In-Reply-To: <490712@nixpkgs.nixlore.dev>
References: <490712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490712/commits/3cb435e5dc9de964d69ea3c2229d1f0a02a0e4a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/ts-warp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
index d2481c1295b0..591cad814f36 100644
--- a/pkgs/by-name/ts/ts-warp/package.nix
+++ b/pkgs/by-name/ts/ts-warp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ts-warp";
-  version = "1.5.8";
+  version = "1.5.11";
 
   src = fetchFromGitHub {
     owner = "mezantrop";
     repo = "ts-warp";
     tag = finalAttrs.version;
-    hash = "sha256-eHw8OUBlrptLzMhG4udjYH/WIXbu+3G9IVLUwO4JlpU=";
+    hash = "sha256-izSQ7VsI+zuX9t2GMjyb5JaXnfkXIGPSf1QUHwaiHvY=";
   };
 
   nativeBuildInputs = [ which ];
