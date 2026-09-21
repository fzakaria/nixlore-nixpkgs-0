From: "ILoveScratch" <ilovescratch@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlist: fix GitAuthor email
Date: Mon, 21 Sep 2026 11:28:26 +0000
Message-ID: <565509.patch.94bd8dbcec96@nixpkgs.nixlore.dev>
In-Reply-To: <565509@nixpkgs.nixlore.dev>
References: <565509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565509/commits/94bd8dbcec9675afc1c4a603db5bfc53fa3696d9
X-GitHub-Login: ILoveScratch2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index 29dd2c9d029a..9d7d074d9279 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-X \"github.com/OpenListTeam/OpenList/v4/internal/conf.GitAuthor=The OpenList Projects Contributors <noreply@openlist.team>\""
+    "-X \"github.com/OpenListTeam/OpenList/v4/internal/conf.GitAuthor=The OpenList Projects Contributors <noreply@oplist.org>\""
     "-X github.com/OpenListTeam/OpenList/v4/internal/conf.Version=${finalAttrs.version}"
     "-X github.com/OpenListTeam/OpenList/v4/internal/conf.WebVersion=${finalAttrs.frontend.version}"
   ];
