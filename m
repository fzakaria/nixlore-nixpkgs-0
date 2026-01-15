From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDictsChromium.de-de: 115.0.5790.170 -> 145.0.7632.45
Date: Thu, 15 Jan 2026 02:34:39 +0000
Message-ID: <480238.patch.b8c0b73138ba@nixpkgs.nixlore.dev>
In-Reply-To: <480238@nixpkgs.nixlore.dev>
References: <480238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480238/commits/b8c0b73138bac7b5b206873dc4817865d5a10d7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries-chromium.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index 40458378adf3..d221c0a8d1bf 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -13,12 +13,12 @@ let
     }:
     stdenv.mkDerivation {
       pname = "hunspell-dict-${shortName}-chromium";
-      version = "115.0.5790.170";
+      version = "145.0.7632.45";
 
       src = fetchgit {
         url = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries";
-        rev = "41cdffd71c9948f63c7ad36e1fb0ff519aa7a37e";
-        hash = "sha256-67mvpJRFFa9eMfyqFMURlbxOaTJBICnk+gl0b0mEHl8=";
+        rev = "cccf64a8acc951afe3f47fee023908e55699bc58";
+        hash = "sha256-mYDPXa64IOKLMNiBiMqDrQMR7gDPI+vdyVc+M7E+ddc=";
       };
 
       dontBuild = true;
