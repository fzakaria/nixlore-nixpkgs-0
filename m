From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDictsChromium.de-de: 145.0.7632.45 -> 157.0.8103.78
Date: Thu, 12 Nov 2026 17:00:01 +0000
Message-ID: <587271.patch.2930047513d4@nixpkgs.nixlore.dev>
In-Reply-To: <587271@nixpkgs.nixlore.dev>
References: <587271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587271/commits/2930047513d463ef3e365537de826a1909644565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries-chromium.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index d221c0a8d1bf..94b84a97f7dd 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -13,12 +13,12 @@ let
     }:
     stdenv.mkDerivation {
       pname = "hunspell-dict-${shortName}-chromium";
-      version = "145.0.7632.45";
+      version = "157.0.8103.78";
 
       src = fetchgit {
         url = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries";
-        rev = "cccf64a8acc951afe3f47fee023908e55699bc58";
-        hash = "sha256-mYDPXa64IOKLMNiBiMqDrQMR7gDPI+vdyVc+M7E+ddc=";
+        rev = "cee14e319bb7603a1157bb4d1e216be64ee82b77";
+        hash = "sha256-9ySOaTS70biP/2tnlby6+L755TRuPIM4lL64aE2E/l4=";
       };
 
       dontBuild = true;
