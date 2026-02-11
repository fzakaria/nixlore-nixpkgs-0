From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsd: add ruuda as maintainer
Date: Wed, 11 Feb 2026 22:38:00 +0000
Message-ID: <489566.patch.21edf1617253@nixpkgs.nixlore.dev>
In-Reply-To: <489566@nixpkgs.nixlore.dev>
References: <489566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489566/commits/21edf1617253c6c23337d1521713a2d23717ad24
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I depend on this package in production, I'm willing to maintain it.
---
 pkgs/by-name/ns/nsd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index b6cf8db8ed3c..e60228f1b7ce 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -90,5 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Authoritative only, high performance, simple and open source name server";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ruuda ];
   };
 })
