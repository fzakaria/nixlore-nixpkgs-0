From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.1 -> 4.10.2
Date: Sat, 31 Oct 2026 18:07:43 +0000
Message-ID: <581484.patch.6ea28b4177e2@nixpkgs.nixlore.dev>
In-Reply-To: <581484@nixpkgs.nixlore.dev>
References: <581484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581484/commits/6ea28b4177e24518959085dc957692cb32270b96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.2
(cherry picked from commit 31c4cd99b96eb379e21e1854f3a553cc7f832bbe)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index e529cdd43919..c6470c6092dd 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -105,11 +105,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.1";
+  version = "4.10.2";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-uHRMb13FVDBieR9WPgUW28lqNhYeGgPEaLO33Mi+Wv8=";
+    hash = "sha256-b80F81DICKQgbWlRrzap7sEbFFtqGiqKKyndNQLgcCI=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
