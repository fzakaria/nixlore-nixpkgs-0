From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rasm: add meta.changelog
Date: Tue, 03 Nov 2026 19:06:16 +0000
Message-ID: <582796.patch.65050ae6c89e@nixpkgs.nixlore.dev>
In-Reply-To: <582796@nixpkgs.nixlore.dev>
References: <582796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582796/commits/65050ae6c89e2132333f709b0e3ed6d6846807a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index 236a58b95f6b..ef62b12a6aea 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "http://rasm.wikidot.com/english-index:home";
+    changelog = "https://github.com/EdouardBERGE/rasm/releases/v${finalAttrs.version}";
     description = "Z80 assembler";
     mainProgram = "rasm";
     # use -n option to display all licenses
