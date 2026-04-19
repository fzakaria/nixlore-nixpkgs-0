From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] utf8cpp: remove submodules from src
Date: Sun, 19 Apr 2026 19:34:21 +0000
Message-ID: <511530.patch.976592be29f4@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/976592be29f4ba3dc220ec14e5c3be559ec6c4fe
X-GitHub-Login: sarahec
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
 
