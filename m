From: "Quinn Heyman" <quinn@emo.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lolcode: add quinnputer as maintainer
Date: Tue, 01 Dec 2026 18:45:16 +0000
Message-ID: <596217.patch.f977d18e06e2@nixpkgs.nixlore.dev>
In-Reply-To: <596217@nixpkgs.nixlore.dev>
References: <596217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596217/commits/f977d18e06e205fa99ff1e3e87750f7013be7ccc
X-GitHub-Login: quinnputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lolcode/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lolcode/package.nix b/pkgs/by-name/lo/lolcode/package.nix
index a296311cd95c..5d7b718405f2 100644
--- a/pkgs/by-name/lo/lolcode/package.nix
+++ b/pkgs/by-name/lo/lolcode/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       whose keywords are LOLspeak.
     '';
     license = lib.licenses.gpl3;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.quinnputer ];
     mainProgram = "lolcode-lci";
     platforms = lib.platforms.unix;
   };
