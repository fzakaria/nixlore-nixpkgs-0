From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_yaziPlugins.mount:_0-unstable-2026-11-09_=E2=86=92_?= =?utf-8?q?0-unstable-2026-12-02?=
Date: Mon, 07 Dec 2026 17:56:50 +0000
Message-ID: <598852.patch.6bd8240bf484@nixpkgs.nixlore.dev>
In-Reply-To: <598852@nixpkgs.nixlore.dev>
References: <598852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598852/commits/6bd8240bf484ce4d52cb821d005dab1fa89bb76c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/70e03737ef91546e33114f94eabaad90d3b75c5f...97fc4fe162280bbb9bc0d9d77c3c46a1f2518036
---
 pkgs/by-name/ya/yazi/plugins/mount/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mount/default.nix b/pkgs/by-name/ya/yazi/plugins/mount/default.nix
index 3f6415343681..00cdc00164bf 100644
--- a/pkgs/by-name/ya/yazi/plugins/mount/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mount/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mount.yazi";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "70e03737ef91546e33114f94eabaad90d3b75c5f";
-    hash = "sha256-a4oddfENYnRD1AhDSBPBRMHgl+MPFnWELuO5uepOsqA=";
+    rev = "97fc4fe162280bbb9bc0d9d77c3c46a1f2518036";
+    hash = "sha256-yOdK1DM7SQEhtF4sjVZUxrsftvcNS5dD23dC90zb5y4=";
   };
 
   meta = {
