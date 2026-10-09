From: "Noah Gitsham" <me@noahgitsham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aalib: add meta.homepage attribute
Date: Fri, 09 Oct 2026 12:04:09 +0000
Message-ID: <572103.patch.85cce4bbfbab@nixpkgs.nixlore.dev>
In-Reply-To: <572103@nixpkgs.nixlore.dev>
References: <572103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572103/commits/85cce4bbfbab568f1843ac0a4d026fd910d65a57
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aalib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 576f7ffd2550..bfd6f2cc2b70 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "ASCII art graphics library";
+    homepage = "https://aa-project.sourceforge.net/aalib/";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl2;
   };
