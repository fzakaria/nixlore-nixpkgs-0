From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: replace `util-linux` with `util-linuxMinimal`
Date: Mon, 15 Sep 2025 19:38:43 +0000
Message-ID: <443251.patch.c25cd2e5eeda@nixpkgs.nixlore.dev>
In-Reply-To: <443251@nixpkgs.nixlore.dev>
References: <443251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443251/commits/c25cd2e5eedae90500f84ef001baa0e6e8f43a78
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 29ed6e6c78f5..644e45a27957 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -7,7 +7,7 @@
   yodl,
   perl,
   groff,
-  util-linux,
+  util-linuxMinimal,
   texinfo,
   ncurses,
   pcre2,
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
     pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    util-linux
+    util-linuxMinimal
     yodl
   ];
 
