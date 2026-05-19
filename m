From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vinyl-cache: 9.0.0 -> 9.0.1
Date: Tue, 19 May 2026 20:04:46 +0000
Message-ID: <522042.patch.8d2dc6741aef@nixpkgs.nixlore.dev>
In-Reply-To: <522042@nixpkgs.nixlore.dev>
References: <522042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522042/commits/8d2dc6741aefde1bf1a000fcbff07c345e743382
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes VSV00019

Co-authored-by:    R. Ryantm <ryantm-bot@ryantm.com>
---
 pkgs/servers/vinyl-cache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/vinyl-cache/default.nix b/pkgs/servers/vinyl-cache/default.nix
index 11f4438ea787..529bba0d7e27 100644
--- a/pkgs/servers/vinyl-cache/default.nix
+++ b/pkgs/servers/vinyl-cache/default.nix
@@ -127,7 +127,7 @@ in
 {
   # EOL 2027-03-16
   vinyl-cache_9 = generic {
-    version = "9.0.0";
-    hash = "sha256-l0DCEMKndifVD9CtbHWdw8oJT8tOZVW6VfynHPSDvRc=";
+    version = "9.0.1";
+    hash = "sha256-Lo7GfNIT6mhkx2OTnWSRICVVc0L60qX/2mx8W1m96xc=";
   };
 }
