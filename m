From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen: 5.0.2 -> 5.0.3
Date: Fri, 04 Dec 2026 10:30:59 +0000
Message-ID: <597453.patch.4957ee0b9f37@nixpkgs.nixlore.dev>
In-Reply-To: <597453@nixpkgs.nixlore.dev>
References: <597453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597453/commits/4957ee0b9f3759db4819b9e343c9012d52a30fbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 6ff48950e865..4162d533b4d4 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "screen";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchurl {
     url = "mirror://gnu/screen/screen-${finalAttrs.version}.tar.gz";
-    hash = "sha256-yposfiQJGbx6wSEkWTrkUpu0619zSdiFeCm34/CzszI=";
+    hash = "sha256-lByY/+zcpL/0u9HNbwj70YlnNTr/xGUhBAqZna+9OaI=";
   };
 
   configureFlags = [
