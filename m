From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpack-c: 6.1.0 -> 7.0.0
Date: Sun, 31 May 2026 00:41:33 +0000
Message-ID: <526177.patch.4224d4acd800@nixpkgs.nixlore.dev>
In-Reply-To: <526177@nixpkgs.nixlore.dev>
References: <526177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526177/commits/4224d4acd8002ec0f4f211f84c7d778d047be1ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msgpack-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msgpack-c/package.nix b/pkgs/by-name/ms/msgpack-c/package.nix
index 2e74d57a41a7..6c8e8400f682 100644
--- a/pkgs/by-name/ms/msgpack-c/package.nix
+++ b/pkgs/by-name/ms/msgpack-c/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "msgpack-c";
-  version = "6.1.0";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "msgpack";
     repo = "msgpack-c";
     tag = "c-${finalAttrs.version}";
-    hash = "sha256-yL1+6w9l1Ccgrh8WXqvHv2yrb9QH+TrHIAFLXGoVuT0=";
+    hash = "sha256-mCVczuKsLGQsOjGQLt0aBW4++GMEkuCHzGifAJk5C54=";
   };
 
   strictDeps = true;
