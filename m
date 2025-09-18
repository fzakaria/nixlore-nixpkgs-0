From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_recycle-bin:_0-unstable-2025-09-15_=E2=86=92_0-unst?= =?utf-8?q?able-2025-09-16?=
Date: Thu, 18 Sep 2025 03:17:56 +0000
Message-ID: <443940.patch.3f8e824be1fb@nixpkgs.nixlore.dev>
In-Reply-To: <443940@nixpkgs.nixlore.dev>
References: <443940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443940/commits/3f8e824be1fbb4a3166ade7a8641df212d73fe09
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
index 765a053fbf16..c621c86acd4f 100644
--- a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "recycle-bin.yazi";
-  version = "0-unstable-2025-09-15";
+  version = "0-unstable-2025-09-16";
 
   src = fetchFromGitHub {
     owner = "uhs-robert";
     repo = "recycle-bin.yazi";
-    rev = "2bd3c588adee5388afe08faea59e8e5437f5adb6";
-    hash = "sha256-hc3K8WUWeptLloDYsZzZfKJyk5J6iyVjuijnUe1fUCM=";
+    rev = "03f6c4a3085c218a0909671dcc2014558fff18a7";
+    hash = "sha256-M33RjtFQhnh9pIFKQKrsvZuWZNbe0lfepDKFsAuaYC4=";
   };
 
   meta = {
