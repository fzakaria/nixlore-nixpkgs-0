From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orage: 4.20.3 -> 4.20.4
Date: Wed, 09 Dec 2026 19:51:57 +0000
Message-ID: <600002.patch.c3aa392913cc@nixpkgs.nixlore.dev>
In-Reply-To: <600002@nixpkgs.nixlore.dev>
References: <600002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600002/commits/c3aa392913cc56130fe5173749f90980637497b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orage/package.nix b/pkgs/by-name/or/orage/package.nix
index 52381abf9f74..0312c69d9ef8 100644
--- a/pkgs/by-name/or/orage/package.nix
+++ b/pkgs/by-name/or/orage/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orage";
-  version = "4.20.3";
+  version = "4.20.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "orage";
     tag = "orage-${finalAttrs.version}";
-    hash = "sha256-0C0vuWvYSBMfyHTQBvfx/Olvg1SjEs9vuT8EOE8Ng70=";
+    hash = "sha256-JNzr8ZpuL9YCqLNtV+dPoqkLryR2NcOCQX+FLSK4d0I=";
   };
 
   nativeBuildInputs = [
