From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] varnish60: 6.0.17 -> 6.0.18
Date: Thu, 21 May 2026 09:37:18 +0000
Message-ID: <522592.patch.87ecac4aa32d@nixpkgs.nixlore.dev>
In-Reply-To: <522592@nixpkgs.nixlore.dev>
References: <522592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522592/commits/87ecac4aa32d525ce67a91a564dc8c71e98f545e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes VSV00019

(cherry picked from commit 8a9c7ad1dbe27ee98117910636e33e30d5e1c9fb)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 45837889e0dc..c7161853e6ac 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -119,8 +119,8 @@ in
 {
   # EOL (LTS) TBA
   varnish60 = common {
-    version = "6.0.17";
-    hash = "sha256-CVmHd1hCDFE/WIZqjc1TfX1O2RqFetdNSO4ihmXoL5k=";
+    version = "6.0.18";
+    hash = "sha256-AULWbT0Mz/12TOcsa6vkiJGmwNIb+lxKJMyyvqo1x/A=";
   };
   # EOL 2026-03-15
   varnish77 = common {
