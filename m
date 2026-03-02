From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kiwix-tools: 3.7.0-unstable-2024-12-21 -> 3.8.1
Date: Mon, 02 Mar 2026 05:23:57 +0000
Message-ID: <495709.patch.8101018f53e1@nixpkgs.nixlore.dev>
In-Reply-To: <495709@nixpkgs.nixlore.dev>
References: <495709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495709/commits/8101018f53e1f44bf36ba589f2eb8ed72404418a
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiwix-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kiwix-tools/package.nix b/pkgs/by-name/ki/kiwix-tools/package.nix
index 9b384f0a8e1f..fa7cad399f3e 100644
--- a/pkgs/by-name/ki/kiwix-tools/package.nix
+++ b/pkgs/by-name/ki/kiwix-tools/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiwix-tools";
-  version = "3.7.0-unstable-2024-12-21";
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "kiwix";
     repo = "kiwix-tools";
-    rev = "43b00419dd3f33eb644e1d83c2e802fc200b2de7";
-    hash = "sha256-Rctb6ZPTXjgSrLRB5VK4CEqYHuEPB7a+SQaNi47cxv0=";
+    tag = finalAttrs.version;
+    hash = "sha256-lq7pP9ftRe26EEVntdY9xs951mvrvUKMMep/Oup4jdE=";
   };
 
   nativeBuildInputs = [
