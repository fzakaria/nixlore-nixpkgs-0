From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceauth: 1.0.10 -> 1.0.11
Date: Sun, 26 Apr 2026 22:00:18 +0000
Message-ID: <513795.patch.9d8a48e88f3a@nixpkgs.nixlore.dev>
In-Reply-To: <513795@nixpkgs.nixlore.dev>
References: <513795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513795/commits/9d8a48e88f3a268cedf1b6e43664c2c5c098adbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iceauth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/iceauth/package.nix b/pkgs/by-name/ic/iceauth/package.nix
index 525de7f1e889..fa0f0834a69b 100644
--- a/pkgs/by-name/ic/iceauth/package.nix
+++ b/pkgs/by-name/ic/iceauth/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "iceauth";
-  version = "1.0.10";
+  version = "1.0.11";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "iceauth";
     tag = "iceauth-${finalAttrs.version}";
-    hash = "sha256-XAk+hffmX02/0wJlXZVSY325I1AyiJ6AozJizsv39Mg=";
+    hash = "sha256-HuC5q5kFek2v+Rzp+TgSRnl6Dr4eKtSl7SuSwfFvOdM=";
   };
 
   strictDeps = true;
