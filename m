From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.83.0 -> 1.1.0
Date: Wed, 02 Sep 2026 15:01:09 +0000
Message-ID: <559178.patch.d29fe0c9bed8@nixpkgs.nixlore.dev>
In-Reply-To: <559178@nixpkgs.nixlore.dev>
References: <559178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559178/commits/d29fe0c9bed8ea2bed349588aa6ce2074ed5b740
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 821b96057d2d..5e6e8f0d3567 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "zarf";
-  version = "0.83.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
     repo = "zarf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-is6JboqHUsKGi3SiXsTf6jG3ycD25CQy2euVZACS7Gk=";
+    hash = "sha256-xeRRv2eCfPL+JJK2NcFnbKUZv741cxoGCVMMXjFE51g=";
   };
 
   vendorHash = null;
