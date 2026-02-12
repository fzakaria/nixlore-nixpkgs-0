From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDictsChromium.de-de: 115.0.5790.170 -> 145.0.7632.45
Date: Thu, 12 Feb 2026 01:29:44 +0000
Message-ID: <489606.patch.9244ddada622@nixpkgs.nixlore.dev>
In-Reply-To: <489606@nixpkgs.nixlore.dev>
References: <489606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489606/commits/9244ddada622871c8451522374f21dbd1117d9b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8c0b73138bac7b5b206873dc4817865d5a10d7e)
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
