From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.registr: add missing dep
Date: Sat, 08 Nov 2025 20:55:59 +0000
Message-ID: <459870.patch.d69b9ba5a9ea@nixpkgs.nixlore.dev>
In-Reply-To: <459870@nixpkgs.nixlore.dev>
References: <459870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459870/commits/d69b9ba5a9eab6897e43f8438f1ff9f04b036f03
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 26b4c3f1f66d..2be9bb765baa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1148,6 +1148,7 @@ let
       bzip2.dev
       xz.dev
       libdeflate
+      zstd.dev
     ];
     RCurl = [ pkgs.curl.dev ];
     R2SWF = [ pkgs.pkg-config ];
