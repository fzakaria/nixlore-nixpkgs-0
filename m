From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: add `mainProgram` meta attr
Date: Sat, 27 Dec 2025 07:11:45 +0000
Message-ID: <474513.patch.241107e2e400@nixpkgs.nixlore.dev>
In-Reply-To: <474513@nixpkgs.nixlore.dev>
References: <474513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474513/commits/241107e2e4007c8932819ee63bd3cf11cea75df2
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 62c5ff003f1f..e785b400f8d7 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tim-janik/jj-fzf";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ bbigras ];
+    mainProgram = "jj-fzf";
     platforms = lib.platforms.all;
   };
 }
