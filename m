From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-anthy: 5.1.10 -> 5.1.11
Date: Sun, 06 Sep 2026 12:40:37 +0000
Message-ID: <560530.patch.fbb575f0977c@nixpkgs.nixlore.dev>
In-Reply-To: <560530@nixpkgs.nixlore.dev>
References: <560530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560530/commits/fbb575f0977cdeabbe77b75d3ef4df3af14b2693
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-anthy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
index afb6c4af67d4..919c6870b0d6 100644
--- a/pkgs/by-name/fc/fcitx5-anthy/package.nix
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-anthy";
-  version = "5.1.10";
+  version = "5.1.11";
 
   src = fetchurl {
     url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.zst";
-    hash = "sha256-t4ZdPAPvUbd2iQvfUlFlpUTjC+RG4nYuDFPIfpBZB4Y=";
+    hash = "sha256-nlmhUat8OmE/zhN+09vSeKVu+H9ptsHsKVyDWxl381Y=";
   };
 
   nativeBuildInputs = [
