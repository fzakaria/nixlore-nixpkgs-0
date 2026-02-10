From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprpwcenter: 0.1.1 -> 0.1.2
Date: Tue, 10 Feb 2026 20:03:59 +0000
Message-ID: <489191.patch.be457fb22bf6@nixpkgs.nixlore.dev>
In-Reply-To: <489191@nixpkgs.nixlore.dev>
References: <489191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489191/commits/be457fb22bf677d0830af64125457517c8670d5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpwcenter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpwcenter/package.nix b/pkgs/by-name/hy/hyprpwcenter/package.nix
index e39d07d5db04..ecf0d5e2229e 100644
--- a/pkgs/by-name/hy/hyprpwcenter/package.nix
+++ b/pkgs/by-name/hy/hyprpwcenter/package.nix
@@ -16,13 +16,13 @@
 
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprpwcenter";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprpwcenter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hxv5Xjlnv70Q/MGLZ4eTlhW8jYhx4gzhn3YL4oc4hN0=";
+    hash = "sha256-HrmLl4Laizh4zd55H6ETNdxrYQvUB4n1/OC6mxwD+D0=";
   };
 
   nativeBuildInputs = [
