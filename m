From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpinator: 2.0.8 -> 2.0.9
Date: Thu, 10 Dec 2026 13:44:17 +0000
Message-ID: <600353.patch.ea4f4ae807ec@nixpkgs.nixlore.dev>
In-Reply-To: <600353@nixpkgs.nixlore.dev>
References: <600353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600353/commits/ea4f4ae807ecd3c6c6976e768f2e3603d858a209
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index f247bb7d1bc8..ba299b665719 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "warpinator";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "warpinator";
     rev = finalAttrs.version;
-    hash = "sha256-DnQ5BjvPjMAwe2Rp8OeOKRjOraUwn8YQ1KtX13yqNNg=";
+    hash = "sha256-ImRacQ2DjUhNiCML88iHR25gyokcmvSGbpFYoxF3M+k=";
   };
 
   nativeBuildInputs = [
