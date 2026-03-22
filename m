From: "Sim-hu" <gisa0142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardopc: fix broken homepage link
Date: Sun, 22 Mar 2026 11:34:10 +0000
Message-ID: <502178.patch.31abe89d9929@nixpkgs.nixlore.dev>
In-Reply-To: <502178@nixpkgs.nixlore.dev>
References: <502178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502178/commits/31abe89d99294699273222509e02bc7615dbd552
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous homepage URL pointed to a non-existent path within the
GitHub repository (/ARDOPC). Updated to point to the repository root.
---
 pkgs/by-name/ar/ardopc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/ardopc/package.nix b/pkgs/by-name/ar/ardopc/package.nix
index eb7ce91710ea..6360c915ea43 100644
--- a/pkgs/by-name/ar/ardopc/package.nix
+++ b/pkgs/by-name/ar/ardopc/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "ARDOP (Amateur Radio Digital Open Protocol) TNC implementation by John Wiseman (GM8BPQ)";
-    homepage = "https://github.com/hamarituc/ardop/ARDOPC";
+    homepage = "https://github.com/hamarituc/ardop";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ oliver-koss ];
     mainProgram = "ardopc";
