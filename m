From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterircd: 0.34.0 -> 0.35.0
Date: Sat, 21 Nov 2026 08:00:59 +0000
Message-ID: <591199.patch.a2dd2858ae13@nixpkgs.nixlore.dev>
In-Reply-To: <591199@nixpkgs.nixlore.dev>
References: <591199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591199/commits/a2dd2858ae130975748092a7153ca18302396477
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matterircd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matterircd/package.nix b/pkgs/by-name/ma/matterircd/package.nix
index 798a00f2e0ba..9e0cda976c47 100644
--- a/pkgs/by-name/ma/matterircd/package.nix
+++ b/pkgs/by-name/ma/matterircd/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "matterircd";
-  version = "0.34.0";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "42wim";
     repo = "matterircd";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-neNpbC9ukNMKvLVFD0AstCOWd0P3tmfdkTVdkGUXYO8=";
+    sha256 = "sha256-W1d21/fqe4eUaKEV0Ltt4lCsXnGrCZ60FaPZAaN7izU=";
   };
 
   vendorHash = null;
