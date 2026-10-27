From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budslink: 0.2.1 -> 0.2.2
Date: Tue, 27 Oct 2026 06:39:33 +0000
Message-ID: <579559.patch.b022ddf52458@nixpkgs.nixlore.dev>
In-Reply-To: <579559@nixpkgs.nixlore.dev>
References: <579559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579559/commits/b022ddf524587f0897d62225798aa2d483b23154
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budslink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
index 2c38885ab4e6..53ae98d96c0e 100644
--- a/pkgs/by-name/bu/budslink/package.nix
+++ b/pkgs/by-name/bu/budslink/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budslink";
-  version = "0.2.1";
+  version = "0.2.2";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "maniacx";
     repo = "BudsLink";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bOVymVN9WoGUKvYUZ93OcIu3Avw1ybmAK3W4uViXzQc=";
+    hash = "sha256-FCoLH808hAKGTPwdCHnMzKxlEg8JyNGc9NkqzAfMM4I=";
   };
 
   postPatch = ''
