From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/93] bore: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:55 +0000
Message-ID: <516961.patch.1454ab9d7df3@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/1454ab9d7df387cb04a7749f9fdb25c44e1a39e9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bore/package.nix b/pkgs/by-name/bo/bore/package.nix
index 69926bd69aa2..e180e0ce38e5 100644
--- a/pkgs/by-name/bo/bore/package.nix
+++ b/pkgs/by-name/bo/bore/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromBitbucket {
     owner = "delan";
     repo = "nonymous";
-    rev = "${pname}-${version}";
+    rev = "bore-${version}";
     sha256 = "1fdnnx7d18gj4rkv1dc6q379dqabl66zks9i0rjarjwcci8m30d9";
   };
 
