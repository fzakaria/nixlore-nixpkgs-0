From: "razahussain81238" <raza.hussain.81238@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Fix syntax error: add missing colon after function parameters
Date: Wed, 29 Oct 2025 08:08:28 +0000
Message-ID: <456681.patch.a9fbb87ebcaf@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/a9fbb87ebcafd546699d48f95bec6af0eb35c6fe
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 7c9713055d52..868539316e05 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -13,7 +13,7 @@
   stdenv,
   util-linux,
   installShellFiles,
-}
+}:
 
 stdenv.mkDerivation rec {
   pname = "jj-fzf";
