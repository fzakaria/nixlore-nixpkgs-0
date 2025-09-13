From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] uutils-coreutils: Add myself as maintainer
Date: Sat, 13 Sep 2025 19:01:58 +0000
Message-ID: <442707.patch.f1e7cc4ea405@nixpkgs.nixlore.dev>
In-Reply-To: <442707@nixpkgs.nixlore.dev>
References: <442707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442707/commits/f1e7cc4ea405b3e8511111ab7bad60dfdbbca1ec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit f26bd9d630661a511ad75d35752db80947263ee7)
---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index 155fbd8d9f55..fabb9f2d8e65 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/uutils/coreutils";
     changelog = "https://github.com/uutils/coreutils/releases/tag/${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ siraben ];
+    maintainers = with lib.maintainers; [
+      siraben
+      matthiasbeyer
+    ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
