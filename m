From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] orage: 4.20.3 -> 4.20.4
Date: Thu, 10 Dec 2026 17:36:10 +0000
Message-ID: <600436.patch.c0bf80f8ea25@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/c0bf80f8ea252bd8a167c138ea1bff048d941ec7
X-GitHub-Login: bfortz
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
