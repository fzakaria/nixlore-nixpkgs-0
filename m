From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitcomet: 0.2.1 -> 0.2.3
Date: Sun, 13 Sep 2026 22:12:35 +0000
Message-ID: <563018.patch.42e59f9cb229@nixpkgs.nixlore.dev>
In-Reply-To: <563018@nixpkgs.nixlore.dev>
References: <563018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563018/commits/42e59f9cb229e394075f79e277b933fe197e6bd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitcomet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
index 858a77a14747..08279295b70c 100644
--- a/pkgs/by-name/gi/gitcomet/package.nix
+++ b/pkgs/by-name/gi/gitcomet/package.nix
@@ -23,17 +23,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitcomet";
-  version = "0.2.1";
+  version = "0.2.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Auto-Explore";
     repo = "GitComet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VRd3HHYuHfOebAT3yC5Tv4CJdFUJkZJHQ8vTzY78OQ0=";
+    hash = "sha256-V8OFHimks8QzV1sSz0DKR5j1HzMFF3mm81SueH87S9E=";
   };
 
-  cargoHash = "sha256-L/UXaXC1zymbNfv7SGmOYSvUy/767mAWqL+3jwJwWcE=";
+  cargoHash = "sha256-RwrSuN8xaE/QyX5IUbdWc5q7qWnm5MSbbSoq1iKTobY=";
 
   # Disable upstream's rustflags overrides to avoid linker and CPU target issues
   postPatch = ''
