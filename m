From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shutter: 0.99.2 -> 0.99.6
Date: Thu, 01 Jan 2026 14:50:34 +0000
Message-ID: <475912.patch.3a939e0795fd@nixpkgs.nixlore.dev>
In-Reply-To: <475912@nixpkgs.nixlore.dev>
References: <475912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475912/commits/3a939e0795fdb6d7f6620e808300f47c5a8b4473
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs two new deps now: Moo, SubQuote.
And remove some now unneeded deps that the changelog mentioned.

Changelog:
https://github.com/shutter-project/shutter/blob/master/CHANGES
---
 pkgs/by-name/sh/shutter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shutter/package.nix b/pkgs/by-name/sh/shutter/package.nix
index 00c9fdf1c01b..b2ab729e4fe2 100644
--- a/pkgs/by-name/sh/shutter/package.nix
+++ b/pkgs/by-name/sh/shutter/package.nix
@@ -32,13 +32,12 @@ let
     ImageExifTool
     JSON
     JSONMaybeXS
-    NetOAuth
     PathClass
     LWP
     LWPProtocolHttps
+    Moo
     NetDBus
     TryTiny
-    WWWMechanize
     HTTPMessage
     HTTPDate
     HTMLForm
@@ -59,18 +58,19 @@ let
     GooCanvas2
     GooCanvas2CairoTypes
     commonsense
+    SubQuote
     TypesSerialiser
   ];
 in
 stdenv.mkDerivation rec {
   pname = "shutter";
-  version = "0.99.2";
+  version = "0.99.6";
 
   src = fetchFromGitHub {
     owner = "shutter-project";
     repo = "shutter";
     rev = "v${version}";
-    sha256 = "sha256-o95skSr6rszh0wsHQTpu1GjqCDmde7aygIP+i4XQW9A=";
+    sha256 = "sha256-2wRPmTpFfgU8xW9Fyn1+TMowcKm3pukT1ck06IWPiGo=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
