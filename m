From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fm-tune: 1.1 -> 1.2
Date: Wed, 08 Jul 2026 11:36:50 +0000
Message-ID: <539571.patch.9537f3696770@nixpkgs.nixlore.dev>
In-Reply-To: <539571@nixpkgs.nixlore.dev>
References: <539571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539571/commits/9537f36967701c562b11371f00d758ea2b08784d
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fm-tune/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fm/fm-tune/package.nix b/pkgs/by-name/fm/fm-tune/package.nix
index 29dbe906f52c..aa7e0663dab4 100644
--- a/pkgs/by-name/fm/fm-tune/package.nix
+++ b/pkgs/by-name/fm/fm-tune/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fm-tune";
-  version = "1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "viraptor";
     repo = "fm_tune";
     rev = finalAttrs.version;
-    hash = "sha256-pwL2G1Ni1Ixw/N0diSoGGIoVrtmF92mWZ5i57OOvkX4=";
+    hash = "sha256-kjTcg8nvhPgpsopIjYsaIsEszYPh86ilkSXMMk+z3x0=";
   };
 
   nativeBuildInputs = [ pkg-config ];
