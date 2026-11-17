From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] openttd: add maintainer
Date: Tue, 17 Nov 2026 08:36:33 +0000
Message-ID: <589395.patch.77fc4cab7009@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/77fc4cab70092f308b80a53d2635df7983d48842
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 42f57509589f..e2e7e3fa6bb9 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       jcumming
       fpletz
+      magicquark
     ];
   };
 })
