From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] trickle: fix homepage
Date: Sat, 26 Sep 2026 10:26:43 +0000
Message-ID: <567139.patch.15b2a4cd6fe1@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/15b2a4cd6fe10de3a5b7ccde2460195e8812aac3
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trickle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trickle/package.nix b/pkgs/by-name/tr/trickle/package.nix
index f1d606714a0f..869ce26368c1 100644
--- a/pkgs/by-name/tr/trickle/package.nix
+++ b/pkgs/by-name/tr/trickle/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Lightweight userspace bandwidth shaper";
     license = lib.licenses.bsd3;
-    homepage = "https://monkey.org/~marius/pages/?page=trickle";
+    homepage = "https://github.com/mariusae/trickle";
     platforms = lib.platforms.linux;
     mainProgram = "trickle";
   };
