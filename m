From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ayugram-desktop: 6.3.10 -> 6.7.8
Date: Thu, 07 May 2026 21:01:09 +0000
Message-ID: <517807.patch.98e1d4139af8@nixpkgs.nixlore.dev>
In-Reply-To: <517807@nixpkgs.nixlore.dev>
References: <517807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517807/commits/98e1d4139af8cb0468a4c0a2b723c79012cca7cf
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AyuGram/AyuGramDesktop/compare/v6.3.10...v6.7.8

Changelog: https://github.com/AyuGram/AyuGramDesktop/releases/tag/v6.7.8
---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 38a5f7b4f486..509577e12c94 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -12,13 +12,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "6.3.10";
+      version = "6.7.8";
 
       src = fetchFromGitHub {
         owner = "AyuGram";
         repo = "AyuGramDesktop";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-kyxnr246bhxHpDUhhEnraDtHZDnF2uU2tdmfIvPnKHo=";
+        hash = "sha256-X0g/zl5pJE8S5rkk7o81LiDNClLEMDyHVxmdoO4X9DE=";
         fetchSubmodules = true;
       };
 
