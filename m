From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rPackages.ragg: fix build
Date: Sun, 02 Nov 2025 22:01:09 +0000
Message-ID: <457916.patch.9d7bcf3b9443@nixpkgs.nixlore.dev>
In-Reply-To: <457916@nixpkgs.nixlore.dev>
References: <457916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457916/commits/9d7bcf3b9443a55f68333311fd1de2fc55609214
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0b4ec5fc52c1..e9f7fd443a7b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1464,6 +1464,7 @@ let
         zlib.dev
         libjpeg.dev
         bzip2.dev
+        libwebp
       ]
       ++ lib.optional stdenv.hostPlatform.isDarwin lerc.dev;
     qqconf = [ pkgs.fftw.dev ];
