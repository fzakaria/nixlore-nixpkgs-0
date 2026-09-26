From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tvm: 0.26.0 -> 0.27.0.post1
Date: Sat, 26 Sep 2026 03:10:59 +0000
Message-ID: <567044.patch.29c35dd2c50b@nixpkgs.nixlore.dev>
In-Reply-To: <567044@nixpkgs.nixlore.dev>
References: <567044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567044/commits/29c35dd2c50ba9dba1b1d9f1f0e8634b73677556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tv/tvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tv/tvm/package.nix b/pkgs/by-name/tv/tvm/package.nix
index a3716971695a..2d97c5d86a80 100644
--- a/pkgs/by-name/tv/tvm/package.nix
+++ b/pkgs/by-name/tv/tvm/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tvm";
-  version = "0.26.0";
+  version = "0.27.0.post1";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "tvm";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-sUVD2vrYh/kC5V+70Xa70e0LJLa7lk+DcFfQdxX6w6g=";
+    hash = "sha256-7m5Ob4qUVJV3ABLXHhvXLKvI1I6ayf91PJCvFUG8KBI=";
   };
 
   nativeBuildInputs = [ cmake ];
