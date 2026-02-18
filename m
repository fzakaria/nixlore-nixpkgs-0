From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/44] i3-swallow: switch to hash
Date: Wed, 18 Feb 2026 16:33:02 +0000
Message-ID: <491803.patch.05620e89fcb8@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/05620e89fcb8099bd523607567d66ada831ccf17
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-swallow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-swallow/package.nix b/pkgs/by-name/i3/i3-swallow/package.nix
index 567690b6237f..c36c2cd2a01e 100644
--- a/pkgs/by-name/i3/i3-swallow/package.nix
+++ b/pkgs/by-name/i3/i3-swallow/package.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication {
     owner = "jamesofarrell";
     repo = "i3-swallow";
     rev = "6fbc04645c483fe733de56b56743e453693d4c78";
-    sha256 = "1l3x8mixwq4n0lnyp0wz5vijgnypamq6lqjazcd2ywl2jv8d6fif";
+    hash = "sha256-LjrT0JaCci8a+0pianBV19sn4y6fg+stBZZg3mNFfdA=";
   };
 
   nativeBuildInputs = [
