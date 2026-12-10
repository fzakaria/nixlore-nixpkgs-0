From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fna3d: 26.11 -> 26.12
Date: Thu, 10 Dec 2026 22:01:43 +0000
Message-ID: <600518.patch.2a57bdc2a9c9@nixpkgs.nixlore.dev>
In-Reply-To: <600518@nixpkgs.nixlore.dev>
References: <600518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600518/commits/2a57bdc2a9c970ce6aa871b465f8f2bfae5cd79b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fna3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
index aa7a21d4d0a0..a286490f877e 100644
--- a/pkgs/by-name/fn/fna3d/package.nix
+++ b/pkgs/by-name/fn/fna3d/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fna3d";
-  version = "26.11";
+  version = "26.12";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FNA3D";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-xnziEeolRGqH1h4nfHzIaMqcqxMmRYTj350cwjghvsY=";
+    hash = "sha256-w+gh5fOqo5BVfiWXj8zzWZMlgNFvZggYfQCUmbN1oPE=";
   };
 
   cmakeFlags = [
