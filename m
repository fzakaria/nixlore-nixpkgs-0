From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] shfmt: meta: add changelog
Date: Fri, 24 Jul 2026 21:29:51 +0000
Message-ID: <545398.patch.e50a4a0bb928@nixpkgs.nixlore.dev>
In-Reply-To: <545398@nixpkgs.nixlore.dev>
References: <545398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545398/commits/e50a4a0bb92817d55cff745e16210893f6e4321b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shfmt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shfmt/package.nix b/pkgs/by-name/sh/shfmt/package.nix
index 809d77702c37..ce93cb6dfc84 100644
--- a/pkgs/by-name/sh/shfmt/package.nix
+++ b/pkgs/by-name/sh/shfmt/package.nix
@@ -50,6 +50,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/mvdan/sh";
+    changelog = "https://github.com/mvdan/sh/releases/tag/v${finalAttrs.version}";
     description = "Shell parser and formatter";
     longDescription = ''
       shfmt formats shell programs. It can use tabs or any number of spaces to indent.
