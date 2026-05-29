From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xml-security-c: set enableParallelBuilding
Date: Fri, 29 May 2026 21:39:04 +0000
Message-ID: <525721.patch.a1dad7f9f704@nixpkgs.nixlore.dev>
In-Reply-To: <525721@nixpkgs.nixlore.dev>
References: <525721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525721/commits/a1dad7f9f7049841ee899798376450bfb62a09e6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xml-security-c/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xm/xml-security-c/package.nix b/pkgs/by-name/xm/xml-security-c/package.nix
index df2c5382637e..8f59060742eb 100644
--- a/pkgs/by-name/xm/xml-security-c/package.nix
+++ b/pkgs/by-name/xm/xml-security-c/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-D60JtD4p9ERh6sowvwBHtE9XWVm3D8saooagDvA6ZtQ=";
   };
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--with-openssl"
     "--with-xerces"
