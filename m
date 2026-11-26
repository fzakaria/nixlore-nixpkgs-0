From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speex: enable structuredAttrs
Date: Thu, 26 Nov 2026 17:22:46 +0000
Message-ID: <593729.patch.7013ceca563d@nixpkgs.nixlore.dev>
In-Reply-To: <593729@nixpkgs.nixlore.dev>
References: <593729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593729/commits/7013ceca563dbcc40af7262a575ef308ab0e311f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
index e5333893c70b..b8102b7f2d83 100644
--- a/pkgs/development/libraries/speex/default.nix
+++ b/pkgs/development/libraries/speex/default.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation rec {
     "--with-fft=gpl-fftw3"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.speex.org/";
     description = "Open Source/Free Software patent-free audio compression format designed for speech";
