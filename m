From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-04-14 -> 0.4.0-unstable-2026-04-18
Date: Thu, 23 Apr 2026 10:07:08 +0000
Message-ID: <512736.patch.088da960b032@nixpkgs.nixlore.dev>
In-Reply-To: <512736@nixpkgs.nixlore.dev>
References: <512736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512736/commits/088da960b0324ccf2f8955f7ad0a163cb097f9a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 81803db671a8..f1fb9e9cd6ae 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-04-14";
+  version = "0.4.0-unstable-2026-04-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "f5d57bd5784b85f9a37e316064d508bad5a70d2b";
-    hash = "sha256-YFGp0uu7coCmDWaI9MKxNo4x6IfQXQMQ85F/z9qTBI8=";
+    rev = "e7347e6a66ef8f9edb50e3e534510c2d3ae6b329";
+    hash = "sha256-TK+lwoEoETcpVe0Xfevg3GUKPQlSKXof+gfmAs6R27Q=";
   };
 
   nativeBuildInputs = [
