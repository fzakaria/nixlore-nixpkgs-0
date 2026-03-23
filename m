From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chelf: mark as linux-only
Date: Mon, 23 Mar 2026 11:11:03 +0000
Message-ID: <502521.patch.5f526272fcd9@nixpkgs.nixlore.dev>
In-Reply-To: <502521@nixpkgs.nixlore.dev>
References: <502521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502521/commits/5f526272fcd93579611b3095bb5abfcac65e43b2
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chelf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chelf/package.nix b/pkgs/by-name/ch/chelf/package.nix
index 6a3ecd6db28e..4de5e4ead268 100644
--- a/pkgs/by-name/ch/chelf/package.nix
+++ b/pkgs/by-name/ch/chelf/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Change or display the stack size of an ELF binary";
     homepage = "https://github.com/Gottox/chelf";
     license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
     mainProgram = "chelf";
   };
