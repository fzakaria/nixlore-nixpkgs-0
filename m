From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-zsh-completions: 0.5.1 -> 0.5.1-unstable-2025-12-12
Date: Wed, 10 Dec 2025 04:16:38 +0000
Message-ID: <469493.patch.70f46016271d@nixpkgs.nixlore.dev>
In-Reply-To: <469493@nixpkgs.nixlore.dev>
References: <469493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469493/commits/70f46016271d1b5dbc048410d6babebbcbd35e91
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-zsh-completions/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-zsh-completions/package.nix b/pkgs/by-name/ni/nix-zsh-completions/package.nix
index 4d06a425fcea..ee5481ad9078 100644
--- a/pkgs/by-name/ni/nix-zsh-completions/package.nix
+++ b/pkgs/by-name/ni/nix-zsh-completions/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nix-zsh-completions";
-  version = "0.5.1";
+  version = "0.5.1-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nix-zsh-completions";
-    tag = finalAttrs.version;
-    hash = "sha256-bgbMc4HqigqgdkvUe/CWbUclwxpl17ESLzCIP8Sz+F8=";
+    rev = "d4ae06bedb9a353ac894862d1d83f60ab4e2ccce";
+    hash = "sha256-ogDhANf4MpVZn5sWZymT0EIjDMTLSHRGzNjHsw/dX8o=";
   };
 
   strictDeps = true;
