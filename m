From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Fix: Remove maintainer from jank package
Date: Sun, 24 May 2026 19:55:31 +0000
Message-ID: <523741.patch.4b0d85abcf7c@nixpkgs.nixlore.dev>
In-Reply-To: <523741@nixpkgs.nixlore.dev>
References: <523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523741/commits/4b0d85abcf7c427addb95b7e4f01ea69182daef4
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 8c5f23907c3d..8db876f7e7ac 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -123,7 +123,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
     homepage = "https://jank-lang.org";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ arik ];
+    maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "jank";
   };
