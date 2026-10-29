From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html-tidy: Change homepage url to a subdomain supporting https
Date: Thu, 29 Oct 2026 15:11:58 +0000
Message-ID: <580552.patch.4a96a1cfd9e2@nixpkgs.nixlore.dev>
In-Reply-To: <580552@nixpkgs.nixlore.dev>
References: <580552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580552/commits/4a96a1cfd9e223b5c0ff9216662772aaaa5f79e6
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html-tidy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/html-tidy/package.nix b/pkgs/by-name/ht/html-tidy/package.nix
index 9c47ba7a636f..85220ec647af 100644
--- a/pkgs/by-name/ht/html-tidy/package.nix
+++ b/pkgs/by-name/ht/html-tidy/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       used to validate and fix HTML data.
     '';
     license = lib.licenses.libpng; # very close to it - the 3 clauses are identical
-    homepage = "http://html-tidy.org";
+    homepage = "https://www.html-tidy.org";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ edwtjo ];
     mainProgram = "tidy";
