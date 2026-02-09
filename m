From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavemon: 0.9.6 -> 0.9.7
Date: Mon, 09 Feb 2026 03:02:13 +0000
Message-ID: <488568.patch.c4240e24b2dc@nixpkgs.nixlore.dev>
In-Reply-To: <488568@nixpkgs.nixlore.dev>
References: <488568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488568/commits/c4240e24b2dcbe4e40010c3cd85154b4be9d582f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wavemon/package.nix b/pkgs/by-name/wa/wavemon/package.nix
index 473ff3f86943..6e0373d951a0 100644
--- a/pkgs/by-name/wa/wavemon/package.nix
+++ b/pkgs/by-name/wa/wavemon/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wavemon";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "uoaerg";
     repo = "wavemon";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-OnELXlnzXamQflCAWuc4fxwvqHZtl+nrlTpkKK4IGKw=";
+    sha256 = "sha256-PLdlh9xs0bROShpFESvRYy78Hig4/rZ8MkQ4LMcgXTg=";
   };
 
   nativeBuildInputs = [
