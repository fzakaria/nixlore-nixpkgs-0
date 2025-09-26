From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yaziPlugins.rsync: 0-unstable-2025-06-09 -> 0-unstable-2025-09-20
Date: Fri, 26 Sep 2025 17:35:47 +0000
Message-ID: <446412.patch.2a834ae1a364@nixpkgs.nixlore.dev>
In-Reply-To: <446412@nixpkgs.nixlore.dev>
References: <446412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446412/commits/2a834ae1a364397b744434316d2b0aca66ace5b5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/rsync/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
index ff5f193623a6..1fe61990500d 100644
--- a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
@@ -5,12 +5,12 @@
 }:
 mkYaziPlugin {
   pname = "rsync.yazi";
-  version = "0-unstable-2025-06-09";
+  version = "0-unstable-2025-09-20";
   src = fetchFromGitHub {
     owner = "GianniBYoung";
     repo = "rsync.yazi";
-    rev = "55631aaaa7654b86469a07bbedf62a5561caa2c9";
-    hash = "sha256-4U6tYAZboMV5YguQIBpcZtcLWwF3TYYFFUXLtVxYxwU=";
+    rev = "824d8a35bf1f13742d19ecd93521bedc547fa809";
+    hash = "sha256-GqrwhJ4Fyxk4vzOSkFPoxvq5EV50YejaB84m2K006Bc=";
   };
 
   meta = {
