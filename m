From: "nitinbhat972" <nitinbhat972@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cwal: add nitinbhat972 as maintainer
Date: Sun, 29 Mar 2026 05:54:59 +0000
Message-ID: <504615.patch.8ec9d015d5fc@nixpkgs.nixlore.dev>
In-Reply-To: <504615@nixpkgs.nixlore.dev>
References: <504615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504615/commits/8ec9d015d5fc0b66bcabfb3cf001b1f24d23157f
X-GitHub-Login: nitinbhat972
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwal/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
index b535acffaa57..87e6ebfd2b89 100644
--- a/pkgs/by-name/cw/cwal/package.nix
+++ b/pkgs/by-name/cw/cwal/package.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "cwal";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ gustlik501 ];
+    maintainers = with lib.maintainers; [
+      gustlik501
+      nitinbhat972
+    ];
   };
 })
