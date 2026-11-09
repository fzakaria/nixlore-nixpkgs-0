From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.3 -> 4.10.4
Date: Mon, 09 Nov 2026 18:41:54 +0000
Message-ID: <585628.patch.350c9867f1ee@nixpkgs.nixlore.dev>
In-Reply-To: <585628@nixpkgs.nixlore.dev>
References: <585628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585628/commits/350c9867f1eee83aadcb5bcc2c26624d89960078
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.4
(cherry picked from commit c58717f26b5c1ce9f61118f68891e1b71a6e7c86)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index c0212cf89854..c888ed070fe0 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -105,11 +105,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.3";
+  version = "4.10.4";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-pb9tV/2LRaxmO4ysZkLr6J36A2XSoA/fOVPw4thNzik=";
+    hash = "sha256-m2eoaTMPNEmPCNyrSe3BxU6aivE2GI0w1e0fuCVxBto=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
