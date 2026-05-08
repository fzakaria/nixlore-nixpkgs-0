From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] antimony: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:51 +0000
Message-ID: <518115.patch.12137714ae57@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/12137714ae57fb2e92f9e032c6c8a1a0202d260e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antimony/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antimony/package.nix b/pkgs/by-name/an/antimony/package.nix
index 2e9a10ff08d8..023961337138 100644
--- a/pkgs/by-name/an/antimony/package.nix
+++ b/pkgs/by-name/an/antimony/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libpng,
   python3,
+  python3Packages,
   libGLU,
   libGL,
   libsForQt5,
@@ -47,7 +48,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libpng
     python3
-    python3.pkgs.boost
+    python3Packages.boost
     libGLU
     libGL
     libsForQt5.qtbase
