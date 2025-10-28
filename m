From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-esr: mark as compatible with unsigned extensions
Date: Tue, 28 Oct 2025 08:06:56 +0000
Message-ID: <456397.patch.0345f0a8ba87@nixpkgs.nixlore.dev>
In-Reply-To: <456397@nixpkgs.nixlore.dev>
References: <456397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456397/commits/0345f0a8ba8756181abc6e81640360393e2565aa
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches both the upstream documentation and experimental observations
---
 .../networking/browsers/firefox/packages/firefox-esr-140.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
index 75c3252c7a1b..5481324abdd4 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
@@ -11,6 +11,7 @@ buildMozillaMach rec {
   pname = "firefox";
   version = "140.4.0esr";
   applicationName = "Firefox ESR";
+  requireSigning = false;
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
     sha512 = "cfce0bdcf6d4599c7b96bccd9fd1390bfb3645db9276a369a30760ce6819850aaa4251869e6bd3c5d8582ea3728b920762c5f16f7ce12ce151c3e74327b8c811";
