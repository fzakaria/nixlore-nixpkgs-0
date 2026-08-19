From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-zsh-plugin: 1.0.0-unstable-2026-08-01 -> 1.0.0
Date: Wed, 19 Aug 2026 11:32:24 +0000
Message-ID: <554256.patch.1620251eba69@nixpkgs.nixlore.dev>
In-Reply-To: <554256@nixpkgs.nixlore.dev>
References: <554256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554256/commits/1620251eba694e97569f8ed2d568011dadcd1d5b
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-zsh-plugin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
index 71b3f7e4a3df..91b54ac287b2 100644
--- a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
+++ b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "fzf-zsh-plugin";
-  version = "1.0.0-unstable-2026-08-01";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "unixorn";
