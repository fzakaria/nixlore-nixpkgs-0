From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nq: change license to cc0
Date: Tue, 04 Aug 2026 17:53:29 +0000
Message-ID: <549231.patch.642b3474995c@nixpkgs.nixlore.dev>
In-Reply-To: <549231@nixpkgs.nixlore.dev>
References: <549231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549231/commits/642b3474995c53d1586de1cb14f08e6f884fb3fe
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src: https://github.com/leahneukirchen/nq/blob/master/COPYING
---
 pkgs/by-name/nq/nq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nq/nq/package.nix b/pkgs/by-name/nq/nq/package.nix
index a70d1dfefa24..d5f0e8848487 100644
--- a/pkgs/by-name/nq/nq/package.nix
+++ b/pkgs/by-name/nq/nq/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Unix command line queue utility";
     homepage = "https://github.com/leahneukirchen/nq";
     changelog = "https://github.com/leahneukirchen/nq/blob/v${finalAttrs.version}/NEWS.md";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.cc0;
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
