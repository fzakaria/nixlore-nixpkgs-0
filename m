From: "Shun Ueda" <me@shu.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maccy: 2.5.1 -> 2.6.1
Date: Fri, 19 Dec 2025 04:07:02 +0000
Message-ID: <472266.patch.9ccc4f514369@nixpkgs.nixlore.dev>
In-Reply-To: <472266@nixpkgs.nixlore.dev>
References: <472266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472266/commits/9ccc4f514369dd2e94af75d0132772f5927e26bb
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index 8c462db0fb44..c0c2a3852e6b 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maccy";
-  version = "2.5.1";
+  version = "2.6.1";
 
   src = fetchurl {
     url = "https://github.com/p0deje/Maccy/releases/download/${finalAttrs.version}/Maccy.app.zip";
-    hash = "sha256-pwMiCAS+1uEtEQv2e1UflxYuuh/qqYJbMcp2ZVvZBTA=";
+    hash = "sha256-hLlbrxlhvfMARRiMhVI3+QwUJqyPEjtK6PdBkfnzhoI=";
   };
 
   dontUnpack = true;
