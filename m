From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shibboleth-sp: fix build for x86_64-linux
Date: Thu, 21 May 2026 20:10:26 +0000
Message-ID: <522781.patch.82fa0bc96651@nixpkgs.nixlore.dev>
In-Reply-To: <522781@nixpkgs.nixlore.dev>
References: <522781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522781/commits/82fa0bc96651b3c2d3867b13daa61bc1b3bcf154
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shibboleth-sp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shibboleth-sp/package.nix b/pkgs/by-name/sh/shibboleth-sp/package.nix
index fcbc58e4bafe..78ae723b6bc0 100644
--- a/pkgs/by-name/sh/shibboleth-sp/package.nix
+++ b/pkgs/by-name/sh/shibboleth-sp/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-apxs"
     "--with-xmltooling=${xml-tooling-c}"
     "--with-saml=${opensaml-cpp}"
+    "--with-boost=${boost.dev}"
     "--with-fastcgi"
     "CXXFLAGS=-std=c++14"
   ];
