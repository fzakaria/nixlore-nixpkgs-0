From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathic: 1.6 -> 1.7
Date: Sat, 21 Nov 2026 21:41:19 +0000
Message-ID: <591485.patch.719d9a61fea5@nixpkgs.nixlore.dev>
In-Reply-To: <591485@nixpkgs.nixlore.dev>
References: <591485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591485/commits/719d9a61fea5c652db0874683758ba5794497cd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mathic/package.nix b/pkgs/by-name/ma/mathic/package.nix
index f0d7d57abc1b..9cc4e5611c35 100644
--- a/pkgs/by-name/ma/mathic/package.nix
+++ b/pkgs/by-name/ma/mathic/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mathic";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "mathic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YGmTvb/OuHdE7XtPafICazM41Wg/xMg/HZptxiX+iWQ=";
+    hash = "sha256-t20d6UqToAhYTod7Cdlp0wuAtegOlGK0dgCxO+nUqIY=";
   };
 
   buildInputs = [
