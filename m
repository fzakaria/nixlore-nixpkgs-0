From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.blackfire: 2026.11.3 -> 2026.11.4
Date: Wed, 02 Dec 2026 10:29:35 +0000
Message-ID: <596545.patch.a6c6e9f9f015@nixpkgs.nixlore.dev>
In-Reply-To: <596545@nixpkgs.nixlore.dev>
References: <596545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596545/commits/a6c6e9f9f015e5d22ae012bdb4beb3daee60ebfe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7cf7c21a49a09473e510860bedc0436f55e5cbdd)
---
 pkgs/by-name/bl/blackfire/php-probe.nix | 50 ++++++++++++-------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index f92692913b0f..75068bdd61fa 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -16,51 +16,51 @@ let
   phpMajor = lib.versions.majorMinor php.version;
   inherit (stdenv.hostPlatform) system;
 
-  version = "2026.11.3";
+  version = "2026.11.4";
 
   hashes = {
     "x86_64-linux" = {
       system = "amd64";
       hash = {
-        "8.1" = "sha256-U6hZoYLToR1RTYzASPgYfojwXeXCY01GOhbziT85bIY=";
-        "8.2" = "sha256-zRpcuSAnuUUJmrHS762x3+0CFwY4E08j3PbMiocEvDE=";
-        "8.3" = "sha256-1x5mf6QdUkdT8btOrSlJV0kGPpZvpCt9Rae8I4AYHEw=";
-        "8.4" = "sha256-1Cki++FerLaH1AAb17XJadZ6CzwF5ZlllAHlbsoQEX4=";
-        "8.5" = "sha256-61yf7NCH8Tk65Xk2hmHoxjTqygkt5PKkaIgSCpzgycU=";
-        "8.6" = "sha256-t/CsA2PUnDYX7/5gl4wSuP4RU429QzJZNgWAcaIJ8lA=";
+        "8.1" = "sha256-8h63B7okwmlBpBO+S72Lto6FOFTY/z5pJ1UDlpHPQ5w=";
+        "8.2" = "sha256-zCW1FeCjdmMH/X+oJ4imUmD942jLihuVDiV2qEaPBeI=";
+        "8.3" = "sha256-bDJAfNn+54ZksPlJ2rMdBkRBvjN8x2+Jht04y6L7GuI=";
+        "8.4" = "sha256-/Npijwm0551PnuFCPZ/e7IcsXZelqHYq0E7SE6HLZF8=";
+        "8.5" = "sha256-7HQie3dBFBQf4T4nltlZVt5207Fh473osJETXr51IUM=";
+        "8.6" = "sha256-JDYFaLIccELcmf+YpjF2Hxn/ZbZgLP++3ux5lCwn2y4=";
       };
     };
     "i686-linux" = {
       system = "i386";
       hash = {
-        "8.1" = "sha256-8zdoLtCivSWuI8GZt7h5oknQBXJo2p4H01ISDs7Hlvk=";
-        "8.2" = "sha256-kaFRpslob4D1rB27H2YqKgjCWkgMLXuUl1l0LTTm2CA=";
-        "8.3" = "sha256-cJvhSr36BIBNov43oYQHP2U7ZhPKC9oMiHfeykBi4J8=";
-        "8.4" = "sha256-sUwnrdR1lM9hoXcmAbvKtuVfRRlDDfFwaU9D0ewAysU=";
-        "8.5" = "sha256-HcDQyaLfX6bx7G2wN9vyJ0aGcvcqDsCAiUeKB5ozHZo=";
-        "8.6" = "sha256-dlYL1XW6Lzt0uyq6aY+iGb+1+TZDG2uPr8nClaBqZv8=";
+        "8.1" = "sha256-WVM9Cth5XE0oP3DMvBtmfQMtQusoRiDP7Umhil2aHVA=";
+        "8.2" = "sha256-U9dl7uyW9dv16pTbPKv/tilusstzqR4GCAKy5Jm3e1I=";
+        "8.3" = "sha256-+rP5jYvKoX+D1zfVqDLiK1DScgpiztVYHkyIJEkdELs=";
+        "8.4" = "sha256-GnrTf9eTfRMlo5EyUcrbfUSsxxwsEJ1assmFA3LteA4=";
+        "8.5" = "sha256-e/xvHNEhdmJATGfuv8RYl6COZRlh+nN9kUJ+LuPHXIM=";
+        "8.6" = "sha256-6wgtT1pC0GXNGLS9ehYpMDgo4Whorr0JZeyEnCQcB1E=";
       };
     };
     "aarch64-linux" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-n3VQ2Dw8kd8scpOS4TVTIP8mJi4PaSu6PnoDL19mLj0=";
-        "8.2" = "sha256-bkXqefDDm0hly9iQfGzxSw0I2iig9RZfxv5TMCkfenY=";
-        "8.3" = "sha256-jSKaCMgzgqQXR2mxW+53P3oBxx6fZqgPlCNOGg9cc18=";
-        "8.4" = "sha256-fgnv5bDBE/mRIkEi3u5ByxDtBzg8a1WOCQZ62CMIFvg=";
-        "8.5" = "sha256-/ZW38XIa8up54vNKZTzmknQrXgHJ8HT5EH6dyRW+klo=";
-        "8.6" = "sha256-CshofMO7oQ+5v4HYLMJdU5M+FKr3+g2gqLvuL6DzGsI=";
+        "8.1" = "sha256-zFUcTGk0FnAibOywZPmGxEcNz89uGqaaWUwjD5QjenA=";
+        "8.2" = "sha256-z9sPeZ9E0uoYT+BYZIqQ19BsHx3qfHsVNwDHzJ8pUoI=";
+        "8.3" = "sha256-XX28qtvfWESf3EcpFLn7I4tkYEQCdaD/vH1kIzKCKqg=";
+        "8.4" = "sha256-0WCjPFpq9tIc5W1NkSoSXz44dojohuJKbJUy1hri4I8=";
+        "8.5" = "sha256-lwJyhI2AJjBwlwd+BVvxTBN+jSgIMjqPm/E4y0KB7Ww=";
+        "8.6" = "sha256-IPrfMOWwFLp6t6qb4vZ4+LF1KZaKSuSQHK+Iu79p8Bg=";
       };
     };
     "aarch64-darwin" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-lOr69ish3jdMapMgVx0ChCJytZl11H+lwmkWBSh0SSQ=";
-        "8.2" = "sha256-syyaSKjW1LED690pivgOGaagVAmsd5Xp05lieGOKp6k=";
-        "8.3" = "sha256-CaIhOPCZDbeWacg4PrBTcfeq66gd9LrwHENZKf4eEbM=";
-        "8.4" = "sha256-9RcwN1O0evqSN2DP9Ms33NfG4zXpMGOx/jQUWFbSjt0=";
-        "8.5" = "sha256-/hJUjfBpSj+CpJEizWp/MxjdllfisUj54EMCXzeY73Q=";
-        "8.6" = "sha256-wA+Rj9J6i4zsDQWJcum/+IYInKNZLBdVY6mbSQkpuVA=";
+        "8.1" = "sha256-3L85esURQDAegLTWMPpTJioXJiKk5hejUQysCEqH/60=";
+        "8.2" = "sha256-k1vcKQiDrnkzNYF6lzndl0LwUuko/4Al/JyJbwjUNIQ=";
+        "8.3" = "sha256-F7fDJyWtmpw3X1+bM9VG4O5OHn9/FENMHlzwxic9hSk=";
+        "8.4" = "sha256-igmtgzCl30wI9QN/mbUE+wL2hBA1uu6wToc6vkVTX+E=";
+        "8.5" = "sha256-+QjeIXnX2svpR7mihDrp2pet1idws7HHh7S7wUgZ9to=";
+        "8.6" = "sha256-laijHu4s3lV1DH9QVJckBC1wJoJbmXxIzDnlpNAu3Xg=";
       };
     };
   };
