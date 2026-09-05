From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.0 -> 4.10.1
Date: Sat, 05 Sep 2026 20:48:22 +0000
Message-ID: <560322.patch.6f7ec2afd465@nixpkgs.nixlore.dev>
In-Reply-To: <560322@nixpkgs.nixlore.dev>
References: <560322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560322/commits/6f7ec2afd465a0064e5be2154d04e43d32689a73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.1
(cherry picked from commit a03897edb895e51642ba2ed1d7a172473da571c6)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 73c8763b5de5..e529cdd43919 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -105,11 +105,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.0";
+  version = "4.10.1";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-w6fnxqVAHd6aRtAmT6RKowMsqYqoZBDEVNPeXGlQXFQ=";
+    hash = "sha256-uHRMb13FVDBieR9WPgUW28lqNhYeGgPEaLO33Mi+Wv8=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
