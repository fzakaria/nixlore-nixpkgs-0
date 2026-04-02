From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] utf8cpp: remove submodules from src
Date: Thu, 02 Apr 2026 19:11:42 +0000
Message-ID: <506096.patch.01be9ec0906d@nixpkgs.nixlore.dev>
In-Reply-To: <506096@nixpkgs.nixlore.dev>
References: <506096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506096/commits/01be9ec0906d91f66bc8893b83ff77c292ac8365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were removed in upstream version 4.0.7 - upstream commit:
https://github.com/nemtrif/utfcpp/commit/79ef7e1cdcfef3ed6fa22adc40c12139be25862e
---
 pkgs/by-name/ut/utf8cpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index f8e88753470f..dc264256f166 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -13,7 +13,6 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nemtrif";
     repo = "utfcpp";
     tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
     hash = "sha256-0FgMKHymFOA3BM7VS8US2is8TmQlL/wWj4nSRihqcDo=";
   };
 
