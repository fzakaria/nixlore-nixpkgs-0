From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snazy: 0.58.1 -> 0.59.0
Date: Wed, 08 Apr 2026 09:12:37 +0000
Message-ID: <507833.patch.cdad3f52c53f@nixpkgs.nixlore.dev>
In-Reply-To: <507833@nixpkgs.nixlore.dev>
References: <507833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507833/commits/cdad3f52c53f7df0cee352550cf4ac8cbda0f9db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snazy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snazy/package.nix b/pkgs/by-name/sn/snazy/package.nix
index 966c23bf18af..348bfa587467 100644
--- a/pkgs/by-name/sn/snazy/package.nix
+++ b/pkgs/by-name/sn/snazy/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snazy";
-  version = "0.58.1";
+  version = "0.59.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "snazy";
     rev = finalAttrs.version;
-    hash = "sha256-sm3FTQ3+cILoKkMe3qvZg2K+rspvJI3SXpDFD3YPXXk=";
+    hash = "sha256-IFe7NodbeSwz931ja2SK3nhvJ9S1uRuKB61N6q+/F9M=";
   };
 
-  cargoHash = "sha256-uRX6qE7tlCvJlWuLtgvuL2DLnqf7+exHLZjAoF0F2PM=";
+  cargoHash = "sha256-JV1xVRAiex3fx27atuy3MylsnogwG2JYWU5Rt7Gty5o=";
 
   nativeBuildInputs = [ installShellFiles ];
 
