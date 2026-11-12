From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xviewer: 3.4.17 -> 3.4.18
Date: Thu, 12 Nov 2026 00:57:29 +0000
Message-ID: <586981.patch.4c6f4ee762dc@nixpkgs.nixlore.dev>
In-Reply-To: <586981@nixpkgs.nixlore.dev>
References: <586981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586981/commits/4c6f4ee762dc6ee7186b348494413a658ae99bef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index f69e97fd2092..c5b3ab0f14f3 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xviewer";
-  version = "3.4.17";
+  version = "3.4.18";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xviewer";
     rev = finalAttrs.version;
-    hash = "sha256-U6p79pgiXdCLLnLZ4h3fvXj9UXG0atBccoBXGvAM5Yo=";
+    hash = "sha256-wnudpAff8XPzj+Y1KL1kj13qh3YPwC59qab0J/A+6b0=";
   };
 
   nativeBuildInputs = [
