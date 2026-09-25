From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] fastd: fix homepage
Date: Fri, 25 Sep 2026 22:34:12 +0000
Message-ID: <566991.patch.e1c46a15b08c@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/e1c46a15b08c991f72f8443d7874989d5780fa5f
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastd/package.nix b/pkgs/by-name/fa/fastd/package.nix
index 6c53a65b74b4..386e5d5dffa5 100644
--- a/pkgs/by-name/fa/fastd/package.nix
+++ b/pkgs/by-name/fa/fastd/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Fast and Secure Tunneling Daemon";
-    homepage = "https://projects.universe-factory.net/projects/fastd/wiki";
+    homepage = "https://fastd.readthedocs.io/";
     license = with lib.licenses; [
       bsd2
       bsd3
