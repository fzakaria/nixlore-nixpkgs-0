From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tectonic-unwrapped: small change to v2 test comment
Date: Sat, 16 May 2026 21:58:24 +0000
Message-ID: <521108.patch.76e2072fd56b@nixpkgs.nixlore.dev>
In-Reply-To: <521108@nixpkgs.nixlore.dev>
References: <521108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521108/commits/76e2072fd56bec2d0fdef289b9c642df54a577c1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 68d0cd3f4d1e..b5c1f90efce5 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -108,7 +108,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::no_segfault_after_failed_compilation"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Test Panics only on Darwin, see:
+    # Another sandbox failing test, see:
     # https://github.com/tectonic-typesetting/tectonic/issues/1352
     "--skip=v2_watch_succeeds"
   ];
