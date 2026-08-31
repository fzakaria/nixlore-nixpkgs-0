From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shellnoob: use hash instead of sha256
Date: Mon, 31 Aug 2026 23:51:00 +0000
Message-ID: <558623.patch.7b6774340bfd@nixpkgs.nixlore.dev>
In-Reply-To: <558623@nixpkgs.nixlore.dev>
References: <558623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558623/commits/7b6774340bfde1851ad038dbd99b32f75f600a97
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellnoob/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shellnoob/package.nix b/pkgs/by-name/sh/shellnoob/package.nix
index c63ce9e95ec6..4d77baaa05c1 100644
--- a/pkgs/by-name/sh/shellnoob/package.nix
+++ b/pkgs/by-name/sh/shellnoob/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
     owner = "reyammer";
     repo = "shellnoob";
     rev = "72cf49804d8ea3de1faa7fae5794449301987bff";
-    sha256 = "xF9OTFFe8godW4+z9MFaFEkjE9FB42bKWwdl9xRcmEo=";
+    hash = "sha256-xF9OTFFe8godW4+z9MFaFEkjE9FB42bKWwdl9xRcmEo=";
   };
 
   buildInputs = [
