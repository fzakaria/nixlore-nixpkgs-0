From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsh: remove unused configureFlag
Date: Sat, 05 Dec 2026 20:03:45 +0000
Message-ID: <598084.patch.bd75eefde82a@nixpkgs.nixlore.dev>
In-Reply-To: <598084@nixpkgs.nixlore.dev>
References: <598084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598084/commits/bd75eefde82ade4b8225652fab3f41b77f60c4da
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure: WARNING: unrecognized options: --with-tcsetpgrp
---
 pkgs/by-name/zs/zsh/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 9409d2276f47..e2d6039b3edb 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-maildir-support"
     "--enable-multibyte"
-    "--with-tcsetpgrp"
     "--enable-pcre"
     "--enable-zshenv=${placeholder "out"}/etc/zshenv"
     "--disable-site-fndir"
