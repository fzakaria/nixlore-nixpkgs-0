From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuck: 1.5.5.8 -> 1.5.5.9
Date: Tue, 10 Nov 2026 23:43:40 +0000
Message-ID: <586472.patch.5cb21888b30f@nixpkgs.nixlore.dev>
In-Reply-To: <586472@nixpkgs.nixlore.dev>
References: <586472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586472/commits/5cb21888b30f2ec0dc5858cda6802989768726e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chuck/package.nix b/pkgs/by-name/ch/chuck/package.nix
index b6ab090c1975..cc9ffb65a410 100644
--- a/pkgs/by-name/ch/chuck/package.nix
+++ b/pkgs/by-name/ch/chuck/package.nix
@@ -14,14 +14,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.5.8";
+  version = "1.5.5.9";
   pname = "chuck";
 
   src = fetchFromGitHub {
     owner = "ccrma";
     repo = "chuck";
     tag = "chuck-${finalAttrs.version}";
-    hash = "sha256-GBgb7Bnq5R9Gs/chstjxO8qf+MfSXVftwCbgNW5qC5Y=";
+    hash = "sha256-TL0mlcymNTX+LtBYATbqGudGZCyJFosNN05vj4ZBHgA=";
   };
 
   nativeBuildInputs = [
