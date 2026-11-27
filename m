From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.4 -> 4.10.5
Date: Fri, 27 Nov 2026 13:36:42 +0000
Message-ID: <594097.patch.b62fb57c5cc7@nixpkgs.nixlore.dev>
In-Reply-To: <594097@nixpkgs.nixlore.dev>
References: <594097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594097/commits/b62fb57c5cc7923562e1f32d29cd4cdad8568bcb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.5
(cherry picked from commit 364f78b85acafb9bd4f4244ea3b5a55d10aceaf4)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index c888ed070fe0..3ba71f76ce9a 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -105,11 +105,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.4";
+  version = "4.10.5";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-m2eoaTMPNEmPCNyrSe3BxU6aivE2GI0w1e0fuCVxBto=";
+    hash = "sha256-GtIsDt4UfZUs+eqjWmHCMnsF+z2QspUjQ5JVnLL4Zq0=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
