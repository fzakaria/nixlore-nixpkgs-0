From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zoxide: add `nushell` completions
Date: Sat, 01 Aug 2026 09:54:36 +0000
Message-ID: <548028.patch.51d4efac6d05@nixpkgs.nixlore.dev>
In-Reply-To: <548028@nixpkgs.nixlore.dev>
References: <548028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548028/commits/51d4efac6d05c35efccd9a1e84f70cc6f1450be8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 376264ed871f6cee0d7d4063123202366694850e)
---
 pkgs/by-name/zo/zoxide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index 877ea5379d04..25d899056ddc 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -62,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd zoxide \
       --bash contrib/completions/zoxide.bash \
       --fish contrib/completions/zoxide.fish \
+      --nushell contrib/completions/zoxide.nu \
       --zsh contrib/completions/_zoxide
   '';
 
