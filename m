From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glpaper: unstable-2022-05-15 -> unstable-2024-08-07
Date: Tue, 05 May 2026 08:41:04 +0000
Message-ID: <516787.patch.79b40f291d65@nixpkgs.nixlore.dev>
In-Reply-To: <516787@nixpkgs.nixlore.dev>
References: <516787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516787/commits/79b40f291d65062098b225ac4f0db3ab33fca1d1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glpaper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glpaper/package.nix b/pkgs/by-name/gl/glpaper/package.nix
index d5e986399fcb..ac620e38788b 100644
--- a/pkgs/by-name/gl/glpaper/package.nix
+++ b/pkgs/by-name/gl/glpaper/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation {
   pname = "glpaper";
-  version = "unstable-2022-05-15";
+  version = "unstable-2024-08-07";
 
   src = fetchFromSourcehut {
     owner = "~scoopta";
     repo = "glpaper";
     vc = "hg";
-    rev = "f89e60b7941fb60f1069ed51af9c5bb4917aab35";
-    sha256 = "sha256-E7FKjt3NL0aAEibfaq+YS2IVvpjNjInA+Rs8SU63/3M=";
+    rev = "af9827d20bfe1956dd88fb2202b38ed0de705305";
+    sha256 = "sha256-zgvnWqsw243jZ9e6fG6L0hDfRRHwzmIdsxwnnWhimu0=";
   };
 
   nativeBuildInputs = [
