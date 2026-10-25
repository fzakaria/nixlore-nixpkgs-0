From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimagereader-qt: 3.4.3 -> 3.4.4
Date: Sun, 25 Oct 2026 21:23:09 +0000
Message-ID: <578985.patch.ac1e94e1d664@nixpkgs.nixlore.dev>
In-Reply-To: <578985@nixpkgs.nixlore.dev>
References: <578985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578985/commits/ac1e94e1d664d1947c9cf872a546ac556021de54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gimagereader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index ecc2d0281bf2..8e4b916adfd6 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gimagereader";
-  version = "3.4.3";
+  version = "3.4.4";
 
   src = fetchFromGitHub {
     owner = "manisandro";
     repo = "gImageReader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-sNAQfTJYL5um65UmCyzIH/0qkF3lF7CnrVQ+dLfYf2Q=";
+    sha256 = "sha256-wSw7Y+JVFmDfqqUYO+gR76958Ij5BpKJxToVhCbJkME=";
   };
 
   nativeBuildInputs = [
