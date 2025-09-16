From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-vi-mode: 0.11.0 -> 0.12.0
Date: Tue, 16 Sep 2025 07:25:11 +0000
Message-ID: <443356.patch.36fc2725f258@nixpkgs.nixlore.dev>
In-Reply-To: <443356@nixpkgs.nixlore.dev>
References: <443356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443356/commits/36fc2725f2580c0c135d17de617713a119d9497c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-vi-mode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-vi-mode/package.nix b/pkgs/by-name/zs/zsh-vi-mode/package.nix
index c24d7d6f1697..9853abd12624 100644
--- a/pkgs/by-name/zs/zsh-vi-mode/package.nix
+++ b/pkgs/by-name/zs/zsh-vi-mode/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zsh-vi-mode";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "jeffreytse";
     repo = "zsh-vi-mode";
     rev = "v${version}";
-    sha256 = "sha256-xbchXJTFWeABTwq6h4KWLh+EvydDrDzcY9AQVK65RS8=";
+    sha256 = "sha256-EYr/jInRGZSDZj+QVAc9uLJdkKymx1tjuFBWgpsaCFw=";
   };
 
   strictDeps = true;
