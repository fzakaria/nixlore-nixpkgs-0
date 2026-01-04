From: "RudiOnTheAir" <newsletter@schwoon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stereotool: fix libXpm scope
Date: Sun, 04 Jan 2026 16:19:29 +0000
Message-ID: <476889.patch.59604c84939d@nixpkgs.nixlore.dev>
In-Reply-To: <476889@nixpkgs.nixlore.dev>
References: <476889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476889/commits/59604c84939d0b733da7f355e6a72713a6837666
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stereotool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index dda6e2abf870..dfbda052aa04 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -157,7 +157,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     bzip2
     zlib
-    libxpm
+    libXpm
     libgcc
     libXfixes
     jack2
