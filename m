From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechatScripts.weechat-notify-send: 0.10 -> 0.11
Date: Wed, 08 Apr 2026 18:30:03 +0000
Message-ID: <508027.patch.1fb336df8e29@nixpkgs.nixlore.dev>
In-Reply-To: <508027@nixpkgs.nixlore.dev>
References: <508027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508027/commits/1fb336df8e29a31b9a3e6860c76b8106081f93bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../irc/weechat/scripts/weechat-notify-send/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
index 4890a8bbe4b7..e0c7710574b9 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "weechat-notify-send";
-  version = "0.10";
+  version = "0.11";
 
   src = fetchFromGitHub {
     owner = "s3rvac";
     repo = "weechat-notify-send";
     rev = "v${version}";
-    sha256 = "sha256-7uw0IdRSxhPrLqdgECKB9eOrtFj+2HTILBhakKiRuNQ=";
+    sha256 = "sha256-a1wRFHJB6avYWdSVAz5Mxd3XEzM8oHs0b5quK93RJm0=";
   };
 
   passthru.scripts = [ "notify_send.py" ];
