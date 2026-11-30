From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn: 1.24.1 -> 1.24.2
Date: Mon, 30 Nov 2026 04:39:34 +0000
Message-ID: <595377.patch.5c8a42069d79@nixpkgs.nixlore.dev>
In-Reply-To: <595377@nixpkgs.nixlore.dev>
References: <595377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595377/commits/5c8a42069d798451ac741c645d04023bb4290ea2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfortivpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index 89317cd67520..09d904b34041 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openfortivpn";
-  version = "1.24.1";
+  version = "1.24.2";
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = "openfortivpn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zJSEBfhb2dFEOW/sJyB7xFLGGUQLjkz20V80L0ew7J8=";
+    hash = "sha256-KeyZuIK2MSc6zO26u7BsZI/aViZtBkiZ9IXIGkhIOtw=";
   };
 
   # we cannot write the config file to /etc and as we don't need the file, so drop it
