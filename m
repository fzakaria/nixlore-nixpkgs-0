From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readsb: 3.16.17 -> 3.16.18
Date: Sun, 25 Oct 2026 01:19:34 +0000
Message-ID: <578590.patch.5366a646f384@nixpkgs.nixlore.dev>
In-Reply-To: <578590@nixpkgs.nixlore.dev>
References: <578590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578590/commits/5366a646f384682ad3e03054e780d6ed15d8334d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readsb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readsb/package.nix b/pkgs/by-name/re/readsb/package.nix
index 6cf616dc8a89..18418b488c09 100644
--- a/pkgs/by-name/re/readsb/package.nix
+++ b/pkgs/by-name/re/readsb/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "readsb";
-  version = "3.16.17";
+  version = "3.16.18";
 
   src = fetchFromGitHub {
     owner = "wiedehopf";
     repo = "readsb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iEnD2ivfkSwyCr18yYEuRv/8Vc7Tzt4Iq71ZmbgTHwE=";
+    hash = "sha256-rRSvFvsa9ik6HWl5LIiVWfZkv5+yTwDxCFWDh2c3t0Q=";
   };
 
   strictDeps = true;
