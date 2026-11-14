From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.8.1 -> 0.8.3
Date: Sat, 14 Nov 2026 12:23:20 +0000
Message-ID: <588121.patch.74b698d05ca1@nixpkgs.nixlore.dev>
In-Reply-To: <588121@nixpkgs.nixlore.dev>
References: <588121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588121/commits/74b698d05ca1eb16511449a1152bebeb4e0c39f0
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index 1fe56934cafd..da2427768b69 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.8.1";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v2tKVu7sBOPwSFHtwfeCZMFkmTHJY3Qa5XAZoNcguZg=";
+    hash = "sha256-kU3PLO1389E+OYvTYJZbsB2QuU84axAlegFldfU/6qU=";
   };
 
   postPatch = ''
