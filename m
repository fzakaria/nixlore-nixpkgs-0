From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubeb: 0-unstable-2026-09-16 -> 0-unstable-2026-10-22
Date: Fri, 23 Oct 2026 19:33:22 +0000
Message-ID: <578010.patch.52335c3020de@nixpkgs.nixlore.dev>
In-Reply-To: <578010@nixpkgs.nixlore.dev>
References: <578010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578010/commits/52335c3020de81688c757d983500b64a1123d850
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubeb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index bf258a651f16..18e0964be060 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
-  version = "0-unstable-2026-09-16";
+  version = "0-unstable-2026-10-22";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cubeb";
-    rev = "e13d9c8855d42bebcd52e69f296404ff437dcdf5";
-    hash = "sha256-kCvebRPnbL394Sn/4qTE+8DzPLVH3dvHe6J9r6OGQJ0=";
+    rev = "dcd7cddafa4b95776cf5d117549ad58e17f23764";
+    hash = "sha256-1eFKin4K8pPeiTz0VfuGfCB8OQCmBFJ4oF47vRl9btE=";
   };
 
   outputs = [
