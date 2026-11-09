From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat-go: 2.7 -> 3.1.1
Date: Mon, 09 Nov 2026 05:39:44 +0000
Message-ID: <585265.patch.d98a0d27b858@nixpkgs.nixlore.dev>
In-Reply-To: <585265@nixpkgs.nixlore.dev>
References: <585265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585265/commits/d98a0d27b858260c5cf04c95b2fa96e5f6c12976
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/scripts/weechat-go/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
index 681264e4c829..b1b114ca203e 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation {
   pname = "weechat-go";
-  version = "2.7";
+  version = "3.1.1";
 
   src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/414cff3ee605ba204b607742430a21443c035b08/python/go.py";
-    hash = "sha256-lbMy+yru5od+NRV4sCYlhCImVeEqwBkX/548HOR1yy4=";
+    url = "https://github.com/weechat/scripts/raw/1e3caac903e0d7873ca76ae7d2451ba5493661de/python/go.py";
+    hash = "sha256-dAq5Lb+CNa//QfOry0NVPBUahu8o1jX1EfsTIMhYffo=";
   };
 
   dontUnpack = true;
