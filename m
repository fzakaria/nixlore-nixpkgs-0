From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beans: 0.4.0 -> 0.4.2
Date: Tue, 10 Mar 2026 21:24:39 +0000
Message-ID: <498644.patch.a728037ef693@nixpkgs.nixlore.dev>
In-Reply-To: <498644@nixpkgs.nixlore.dev>
References: <498644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498644/commits/a728037ef693f65a9078b66fddd54354510f6e44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beans/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
index 36e6b0a1741f..d2d7854b7d35 100644
--- a/pkgs/by-name/be/beans/package.nix
+++ b/pkgs/by-name/be/beans/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "beans";
-  version = "0.4.0";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "hmans";
     repo = "beans";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3SgTqR5DGAb5r+VU3YknoWATqglq8G7QV3kTVUSL9u4=";
+    hash = "sha256-wJXdl4C9jwtEyKVgdXRU9GCBqjkdJ6N58pK5kEL9tnY=";
   };
 
   vendorHash = "sha256-TprfPZ/clb7PLMAkxF0y78bCef4XarhgHlIhIPn1nQA=";
