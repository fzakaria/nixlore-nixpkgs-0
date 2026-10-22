From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] horcrux: add maintainer
Date: Thu, 22 Oct 2026 19:31:26 +0000
Message-ID: <577505.patch.1c32ea7bcf69@nixpkgs.nixlore.dev>
In-Reply-To: <577505@nixpkgs.nixlore.dev>
References: <577505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577505/commits/1c32ea7bcf69ec36aea966d827e42387d82dd026
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/horcrux/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
index bf73eacc0d3a..ead77861f447 100644
--- a/pkgs/by-name/ho/horcrux/package.nix
+++ b/pkgs/by-name/ho/horcrux/package.nix
@@ -22,6 +22,9 @@ buildGoModule {
     homepage = "https://github.com/jesseduffield/horcrux";
     license = lib.licenses.mit;
     mainProgram = "horcrux";
-    maintainers = with lib.maintainers; [ mh ];
+    maintainers = with lib.maintainers; [
+      mh
+      coolcuber
+    ];
   };
 }
