From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] media-downloader: 5.6.6 -> 5.6.8
Date: Tue, 27 Oct 2026 20:18:54 +0000
Message-ID: <579777.patch.76b9b7149e94@nixpkgs.nixlore.dev>
In-Reply-To: <579777@nixpkgs.nixlore.dev>
References: <579777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579777/commits/76b9b7149e94a35505f31a8da0a9c40c05b0db45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-downloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index 7b7e0c86ef71..2bc034352641 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "media-downloader";
-  version = "5.6.6";
+  version = "5.6.8";
 
   src = fetchFromGitHub {
     owner = "mhogomchungu";
     repo = "media-downloader";
     rev = finalAttrs.version;
-    hash = "sha256-eXjXcyq4dCHRCPE53WNCUyznOfgw3XT6a/2L5hvrofU=";
+    hash = "sha256-IgA+RZp20GXAboNJrJPPKIZvSMEl7Zf1EJ8aIroU9Vo=";
   };
 
   nativeBuildInputs = [
