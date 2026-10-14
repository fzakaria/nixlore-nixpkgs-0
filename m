From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sby: 0.69 -> 0.70
Date: Wed, 14 Oct 2026 21:20:36 +0000
Message-ID: <574148.patch.1950e6e67764@nixpkgs.nixlore.dev>
In-Reply-To: <574148@nixpkgs.nixlore.dev>
References: <574148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574148/commits/1950e6e677644adc5d40c973b7170ee9c1d6e6de
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sby/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index 5dbe0043e237..0a8fff32f3ad 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -20,7 +20,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sby";
-  version = "0.69";
+  version = "0.70";
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
