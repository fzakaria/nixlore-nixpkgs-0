From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiddlywiki: 5.4.0 -> 5.4.1
Date: Mon, 13 Jul 2026 14:16:44 +0000
Message-ID: <541468.patch.0f3666306c85@nixpkgs.nixlore.dev>
In-Reply-To: <541468@nixpkgs.nixlore.dev>
References: <541468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541468/commits/0f3666306c85c0720c5b4c1cbd52a760da850873
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddlywiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiddlywiki/package.nix b/pkgs/by-name/ti/tiddlywiki/package.nix
index e5c2b4b31141..2fb09c6a47c4 100644
--- a/pkgs/by-name/ti/tiddlywiki/package.nix
+++ b/pkgs/by-name/ti/tiddlywiki/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tiddlywiki";
-  version = "5.4.0";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "tiddlywiki";
     repo = "tiddlywiki5";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MvX10TwSRQxB8qqLtnlxCelDL6CDlSHGWccv4Xh630I=";
+    hash = "sha256-nHD8bb78MexdpHpM6n805dfqQwJw3wB78PR7V7AS3Ek=";
   };
 
   nativeBuildInputs = [
