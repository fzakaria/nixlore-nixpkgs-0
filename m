From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] rescript-language-server: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:18 +0000
Message-ID: <526206.patch.7d561e215afb@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/7d561e215afb136bb78767734dbca06321f31d32
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rescript-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
index b03be0306020..50854367dbbd 100644
--- a/pkgs/by-name/re/rescript-language-server/package.nix
+++ b/pkgs/by-name/re/rescript-language-server/package.nix
@@ -73,6 +73,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.mit;
     # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/CONTRIBUTING.md?plain=1#L186
     platforms = with lib.platforms; linux ++ darwin ++ windows ++ freebsd;
-    maintainers = with lib.maintainers; [ RossSmyth ];
+    maintainers = [ ];
   };
 })
