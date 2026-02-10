From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtitleeditor: 0.55.0 -> 0.56.2
Date: Tue, 10 Feb 2026 03:55:42 +0000
Message-ID: <488939.patch.bec390f20013@nixpkgs.nixlore.dev>
In-Reply-To: <488939@nixpkgs.nixlore.dev>
References: <488939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488939/commits/bec390f200131f2cbacca8f5783d9560ac3845da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subtitleeditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/subtitleeditor/package.nix b/pkgs/by-name/su/subtitleeditor/package.nix
index 7676ad413f57..ff0427899d63 100644
--- a/pkgs/by-name/su/subtitleeditor/package.nix
+++ b/pkgs/by-name/su/subtitleeditor/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "subtitleeditor";
-  version = "0.55.0";
+  version = "0.56.2";
 
   src = fetchFromGitHub {
     owner = "subtitleeditor";
     repo = "subtitleeditor";
     tag = finalAttrs.version;
-    hash = "sha256-jhKewfhJ97zxUPp1P2twmgNkMQa/hi2ZZZ8mOFcCOlQ=";
+    hash = "sha256-Pb4+FU8TiVc0iqV2NBJzrXWqM3vp4X8If2Opb6NdvLw=";
   };
 
   nativeBuildInputs = [
