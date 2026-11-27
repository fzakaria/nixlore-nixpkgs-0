From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui: 1.6.0 -> 1.6.1
Date: Fri, 27 Nov 2026 03:09:09 +0000
Message-ID: <593950.patch.1f9131a3ab17@nixpkgs.nixlore.dev>
In-Reply-To: <593950@nixpkgs.nixlore.dev>
References: <593950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593950/commits/1f9131a3ab17b39f6b843c1b081b429c70a1fa23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index fe9a72c6987f..28eff1f0e389 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jellyfin-tui";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "dhonus";
     repo = "jellyfin-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+ACqw95a761H6ye8dwZDhKIUQbAy80n+43wLysYgr8k=";
+    hash = "sha256-EHlK2K22xXyNDOKKFdZ/yuACq0ozsNGBAs69/DkINWo=";
   };
 
-  cargoHash = "sha256-ZY/wBrziKoYkY+uGdxK/JTWpQmvT3xORf9U4Fhx1Jwo=";
+  cargoHash = "sha256-uuQhEOQs5FIKF8c4EAkEHN95/xjRwUR+F7o4FFgmVq0=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
