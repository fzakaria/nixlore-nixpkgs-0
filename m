From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-completions: 0.35.0 -> 0.36.0
Date: Mon, 09 Mar 2026 18:54:05 +0000
Message-ID: <498309.patch.19ebbbe2517f@nixpkgs.nixlore.dev>
In-Reply-To: <498309@nixpkgs.nixlore.dev>
References: <498309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498309/commits/19ebbbe2517f2801b643f75cb959b0e621f21f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-completions/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-completions/package.nix b/pkgs/by-name/zs/zsh-completions/package.nix
index 6be2806c2c5a..dc3623af96ce 100644
--- a/pkgs/by-name/zs/zsh-completions/package.nix
+++ b/pkgs/by-name/zs/zsh-completions/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsh-completions";
-  version = "0.35.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "zsh-users";
     repo = "zsh-completions";
     rev = finalAttrs.version;
-    sha256 = "sha256-GFHlZjIHUWwyeVoCpszgn4AmLPSSE8UVNfRmisnhkpg=";
+    sha256 = "sha256-XCSC7DyhfnxzKjtbdsu7/pyw8eoVLPdthEoFZ8rBAyo=";
   };
 
   strictDeps = true;
