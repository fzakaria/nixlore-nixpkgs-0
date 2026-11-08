From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.2 -> 4.10.3
Date: Sun, 08 Nov 2026 10:38:57 +0000
Message-ID: <584895.patch.56045d24455b@nixpkgs.nixlore.dev>
In-Reply-To: <584895@nixpkgs.nixlore.dev>
References: <584895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584895/commits/56045d24455bf1ddbeff003b5ebca057afa77e8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.3
(cherry picked from commit 9ba9803ad6a98d89fdc59238dabd76afc239cba1)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index c6470c6092dd..c0212cf89854 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -105,11 +105,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.2";
+  version = "4.10.3";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-b80F81DICKQgbWlRrzap7sEbFFtqGiqKKyndNQLgcCI=";
+    hash = "sha256-pb9tV/2LRaxmO4ysZkLr6J36A2XSoA/fOVPw4thNzik=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
