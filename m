From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] rPackages.RSclient: fix dependencies
Date: Fri, 10 Jul 2026 20:13:34 +0000
Message-ID: <540492.patch.2a2007b3fc54@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/2a2007b3fc54ab48ffe38dfd2b4e5d1b50e35cbd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6808746da481..4e0757917c40 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -448,7 +448,6 @@ let
     ];
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
-    RSclient = [ pkgs.openssl.dev ];
     RVowpalWabbit = with pkgs; [
       zlib.dev
       boost
@@ -1122,6 +1121,7 @@ let
       quantlib.dev
       boost.dev
     ];
+    RSclient = [ pkgs.openssl ];
     Rarr = [ pkgs.zlib.dev ];
     Rbowtie = with pkgs; [ zlib.dev ];
     Rbowtie2 = [ pkgs.zlib.dev ];
