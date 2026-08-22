From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] simplepkg: use writeShellScriptBin for wrapper to avoid heredoc/treefmt conflict
Date: Sat, 22 Aug 2026 00:09:12 +0000
Message-ID: <555243.patch.e7916ed1eb0f@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/e7916ed1eb0f79dcf68de79d4ee615fcc27fdd30
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index b5b0e7bdd573..e76c838780a4 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
   meta = {
     description = "Declarative-feeling pkg manager for NixOS packages.nix";
-    homepage = "https://github.com/void01n/simple-pkg";\;
+    homepage = "https://github.com/void01n/simple-pkg";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "pkg";
