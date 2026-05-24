From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Fix: Remove maintainer again
Date: Sun, 24 May 2026 19:55:33 +0000
Message-ID: <523741.patch.be7dfc868941@nixpkgs.nixlore.dev>
In-Reply-To: <523741@nixpkgs.nixlore.dev>
References: <523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523741/commits/be7dfc868941ef808d19a6547042eec1e30fad62
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 74eab647e6b3..e74c45b20d17 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -114,7 +114,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
     homepage = "https://jank-lang.org";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ arik ];
+    maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "jank";
   };
