From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ting: 0.1.0 -> 0.1.1
Date: Sun, 17 May 2026 00:22:06 +0000
Message-ID: <521131.patch.5d37119c33e9@nixpkgs.nixlore.dev>
In-Reply-To: <521131@nixpkgs.nixlore.dev>
References: <521131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521131/commits/5d37119c33e94ecd2dcc855e5510184e0154b7bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ting/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/ting/package.nix b/pkgs/by-name/ti/ting/package.nix
index 189320e4a6e2..b1b6e62d3b45 100644
--- a/pkgs/by-name/ti/ting/package.nix
+++ b/pkgs/by-name/ti/ting/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ting";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "dhth";
     repo = "ting";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k6TJ9/YtsjNNYPj8YUGCfaQaVwXHoUQG4muOvrkN34A=";
+    hash = "sha256-D5u/zRjUu+fku6MdtBuwjYQqCkaQbI4sN0UR5NLFN8c=";
   };
 
-  cargoHash = "sha256-yDSOXvRRBIDYhggj1SwAHxI3jv+xAs2LTUmUqPxCk00=";
+  cargoHash = "sha256-17hmYsbOOJcrepwI4Q6VuB42SF7ec+BJYTlGKmxkL5w=";
 
   nativeBuildInputs = [ pkg-config ];
 
