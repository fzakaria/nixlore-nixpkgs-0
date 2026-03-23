From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/64] node-gyp-build: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:31 +0000
Message-ID: <502781.patch.5dd5ce0d4faf@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/5dd5ce0d4faff398d2e05d604774e953f2de2fc2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-gyp-build/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/node-gyp-build/package.nix b/pkgs/by-name/no/node-gyp-build/package.nix
index e65f2905e657..1b70f64a1bc4 100644
--- a/pkgs/by-name/no/node-gyp-build/package.nix
+++ b/pkgs/by-name/no/node-gyp-build/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Build tool and bindings loader for node-gyp that supports prebuilds";
     homepage = "https://github.com/prebuild/node-gyp-build";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "node-gyp-build";
   };
 })
