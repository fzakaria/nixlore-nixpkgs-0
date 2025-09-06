From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tlclient: add kyehn as maintainer
Date: Sat, 06 Sep 2025 02:59:49 +0000
Message-ID: <440575.patch.1a4943a67fab@nixpkgs.nixlore.dev>
In-Reply-To: <440575@nixpkgs.nixlore.dev>
References: <440575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440575/commits/1a4943a67fab2bc1e35f1f6dac6c7eb1d22a2a82
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlclient/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
index d9cc733310ca..c6c8ec39864f 100644
--- a/pkgs/by-name/tl/tlclient/package.nix
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -64,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
     homepage = "https://www.cendio.com/";
     changelog = "https://www.cendio.com/thinlinc/docs/relnotes/${version}/";
-    maintainers = with lib.maintainers; [ felixalbrigtsen ];
+    maintainers = with lib.maintainers; [
+      felixalbrigtsen
+      kyehn
+    ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
     broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
     mainProgram = "tlclient";
