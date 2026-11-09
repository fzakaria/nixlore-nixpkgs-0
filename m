From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat-grep: 0.8.5 -> 0.8.6
Date: Mon, 09 Nov 2026 05:39:57 +0000
Message-ID: <585266.patch.dfc0b39940d7@nixpkgs.nixlore.dev>
In-Reply-To: <585266@nixpkgs.nixlore.dev>
References: <585266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585266/commits/dfc0b39940d72b06353f392b45eb94426b5e3f3b
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/scripts/weechat-grep/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
index b3df9ec2baff..d8993c72a205 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation {
   pname = "weechat-grep";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/5ee93d56f371c829d2798a5446a14292c180f70b/python/grep.py";
-    hash = "sha256-EVcoxjTTjXOYD8DppD+IULxpKerEdolmlgphrulFGC0=";
+    url = "https://github.com/weechat/scripts/raw/1e3caac903e0d7873ca76ae7d2451ba5493661de/python/grep.py";
+    hash = "sha256-qxa3HxvoLhGffnfXVCrvRWE5h9vHsXuegPx6hYJ5WV0=";
   };
 
   dontUnpack = true;
