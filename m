From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat-colorize_nicks: 27 -> 35
Date: Mon, 09 Nov 2026 05:40:08 +0000
Message-ID: <585267.patch.2687b625689d@nixpkgs.nixlore.dev>
In-Reply-To: <585267@nixpkgs.nixlore.dev>
References: <585267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585267/commits/2687b625689dde2af8e268d009d9e450bbf62ffd
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../irc/weechat/scripts/colorize_nicks/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
index e3553316649d..0ee4f1264d59 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation {
   pname = "weechat-colorize_nicks";
-  version = "27";
+  version = "35";
 
   src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/bc8a9051800779a036ba11689a277cd5f03657b2/python/colorize_nicks.py";
-    hash = "sha256-umuxcwoTm60vqrVC3h3V+qwbQaUOKoOjDCf4vRHyKkI=";
+    url = "https://github.com/weechat/scripts/raw/1e3caac903e0d7873ca76ae7d2451ba5493661de/python/colorize_nicks.py";
+    hash = "sha256-JOvJuagK7810a/bhEdTm6UGgSTfmHCGWXZC0lYVcjU4=";
   };
 
   dontUnpack = true;
