From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] oils-for-unix: update changelog
Date: Thu, 30 Apr 2026 01:49:27 +0000
Message-ID: <514921.patch.d1772fc5a777@nixpkgs.nixlore.dev>
In-Reply-To: <514921@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921/commits/d1772fc5a7778edb216f6737cd2433bd0a2b0735
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oils-for-unix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oi/oils-for-unix/package.nix b/pkgs/by-name/oi/oils-for-unix/package.nix
index b60241dd8347..cd5e5f2b7934 100644
--- a/pkgs/by-name/oi/oils-for-unix/package.nix
+++ b/pkgs/by-name/oi/oils-for-unix/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       mkg20001
       melkor333
     ];
-    changelog = "https://www.oils.pub/release/${finalAttrs.version}/changelog.html";
+    changelog = "https://oils.pub/release/${finalAttrs.version}/changelog.html";
   };
 
   passthru =
