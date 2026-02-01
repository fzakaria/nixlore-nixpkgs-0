From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gensort: set pname
Date: Sun, 01 Feb 2026 00:44:13 +0000
Message-ID: <485778.patch.7e8bec8ff864@nixpkgs.nixlore.dev>
In-Reply-To: <485778@nixpkgs.nixlore.dev>
References: <485778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485778/commits/7e8bec8ff8649f717b94264a6d168099591bfc31
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gensort/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
index fb15fa009dc4..1626809d30a1 100644
--- a/pkgs/by-name/ge/gensort/package.nix
+++ b/pkgs/by-name/ge/gensort/package.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "gensort";
+  pname = "gensort";
   version = "1.5";
 
   src = fetchurl {
