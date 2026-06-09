From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fontconfig: add `doc` output
Date: Tue, 09 Jun 2026 22:54:24 +0000
Message-ID: <530122.patch.d48e2a2e367a@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122/commits/d48e2a2e367a38ea416596f2c6e7ad26a58dbe05
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves 1108K from `out` to `doc`.
---
 pkgs/development/libraries/fontconfig/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 37786c3c8781..493e2080925e 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
     "out"
     "man"
+    "doc"
   ]; # $out contains all the config
 
   # GitLab repositrory does not include pre-generated man pages.
