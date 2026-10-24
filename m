From: "KMalone42" <159460593+KMalone42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ge/genoffice/package.nix
Date: Sat, 24 Oct 2026 01:06:48 +0000
Message-ID: <578113.patch.a21756b1c24f@nixpkgs.nixlore.dev>
In-Reply-To: <578113@nixpkgs.nixlore.dev>
References: <578113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578113/commits/a21756b1c24f2df3df8a6081a08bfc543f07082f
X-GitHub-Login: KMalone42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ge/genoffice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/genoffice/package.nix b/pkgs/by-name/ge/genoffice/package.nix
index 1e1a2e2c8eb5..cd76f72ba371 100644
--- a/pkgs/by-name/ge/genoffice/package.nix
+++ b/pkgs/by-name/ge/genoffice/package.nix
@@ -35,7 +35,7 @@ buildNpmPackage (finalAttrs: {
     owner = "genspark-ai";
     repo = "genoffice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OxZxMH/mHNkJ8Fp2yCqraYRUz7QrJzuIZTjHhUpLFgc=";
+    hash = "sha256-X2HdpRHQlqEo9v5ZEYSSungerr/uSqZPhbEYQG477e0=";
   };
 
   buildInputs = [
