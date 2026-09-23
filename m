From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: 12.0.0 -> 12.1.0
Date: Wed, 23 Sep 2026 23:58:04 +0000
Message-ID: <566360.patch.e1fd544bb9ae@nixpkgs.nixlore.dev>
In-Reply-To: <566360@nixpkgs.nixlore.dev>
References: <566360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566360/commits/e1fd544bb9aedd7eae69b9822af3fffdaadcbce1
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 12.0.0 and earlier, the executable was called `tauonmb`.
---
 pkgs/by-name/ta/tauon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 6be51d2985af..8c1f1a2316e1 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -28,12 +28,12 @@
   withDiscordRPC ? true,
 }:
 let
-  version = "12.0.0";
+  version = "12.1.0";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-IefyP/sKdalt6HZR8SirFnVP+qZY6U843Jr2OoZW+xU=";
+    hash = "sha256-Fy7NGZOUsrqgaIXUHqoNgK3A2OxnbFwJZfJDERsP6KA=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
