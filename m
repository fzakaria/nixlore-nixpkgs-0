From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/82] rPackages.lnmixsurv: add missing dep
Date: Fri, 31 Oct 2025 23:05:56 +0000
Message-ID: <457385.patch.986fa5f06808@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/986fa5f06808d98dd7bb3e762cf3ac30944c2e6c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..9e541bd6edd4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1030,6 +1030,7 @@ let
       zlib.dev
       ncurses.dev
     ];
+    lnmixsurv = [ pkgs.gsl.dev ];
     svKomodo = [ pkgs.which ];
     transmogR = [ pkgs.zlib.dev ];
     ulid = [ pkgs.zlib.dev ];
