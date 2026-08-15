From: "fjij" <30779570+fjij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update description
Date: Sat, 15 Aug 2026 02:39:16 +0000
Message-ID: <552853.patch.9c01702d050e@nixpkgs.nixlore.dev>
In-Reply-To: <552853@nixpkgs.nixlore.dev>
References: <552853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552853/commits/9c01702d050e7bd8a4bcc0ea979b60acfbd6c3f2
X-GitHub-Login: fjij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackblaster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stackblaster/package.nix b/pkgs/by-name/st/stackblaster/package.nix
index abbe00d0c7c0..edf624d80a7c 100644
--- a/pkgs/by-name/st/stackblaster/package.nix
+++ b/pkgs/by-name/st/stackblaster/package.nix
@@ -22,7 +22,7 @@ buildGoModule {
   nativeCheckInputs = [ git ];
 
   meta = with lib; {
-    description = "TODO";
+    description = "Graphite-flavored CLI for GitHub stacked PRs";
     homepage = "https://github.com/fjij/stackblaster";
     license = licenses.mit;
     maintainers = with lib.maintainers; [ ];
