From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] varnish60: 6.0.17 -> 6.0.18
Date: Tue, 19 May 2026 20:16:26 +0000
Message-ID: <522046.patch.8a9c7ad1dbe2@nixpkgs.nixlore.dev>
In-Reply-To: <522046@nixpkgs.nixlore.dev>
References: <522046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522046/commits/8a9c7ad1dbe27ee98117910636e33e30d5e1c9fb
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes VSV00019
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 332ca241d14a..3c0adb9d335e 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -154,8 +154,8 @@ in
 {
   # EOL (LTS) TBA
   varnish60 = common {
-    version = "6.0.17";
-    hash = "sha256-CVmHd1hCDFE/WIZqjc1TfX1O2RqFetdNSO4ihmXoL5k=";
+    version = "6.0.18";
+    hash = "sha256-AULWbT0Mz/12TOcsa6vkiJGmwNIb+lxKJMyyvqo1x/A=";
   };
   # EOL 2026-09-15
   varnish80 = common {
