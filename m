From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] supertuxkart: add iedame to maintainers
Date: Sat, 05 Dec 2026 07:23:39 +0000
Message-ID: <597828.patch.a24deff65c81@nixpkgs.nixlore.dev>
In-Reply-To: <597828@nixpkgs.nixlore.dev>
References: <597828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597828/commits/a24deff65c81731ea751a343173f67f6035f903d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/su/supertuxkart/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
index d58efaa77b1e..28fd2aa1063e 100644
--- a/pkgs/by-name/su/supertuxkart/package.nix
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -204,6 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://supertuxkart.net/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
+      iedame
       peterhoeg
       philocalyst
       SchweGELBin
