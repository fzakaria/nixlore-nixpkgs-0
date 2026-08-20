From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/13]_yaziPlugins.chmod:_0-unstable-2026-07-01_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-19?=
Date: Thu, 20 Aug 2026 20:19:12 +0000
Message-ID: <554809.patch.ab9c0aac3595@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/ab9c0aac35956c27b95e066e50ab061776e8eac8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/65559fd3edc33cb0fd24ec92874c763fa5f68e3e...213f300c234499e580b139e18321f7ce989d0bae
---
 pkgs/by-name/ya/yazi/plugins/chmod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/chmod/default.nix b/pkgs/by-name/ya/yazi/plugins/chmod/default.nix
index a3a10a9237e8..b060ddb5fa6c 100644
--- a/pkgs/by-name/ya/yazi/plugins/chmod/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/chmod/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "chmod.yazi";
-  version = "0-unstable-2026-07-01";
+  version = "0-unstable-2026-08-19";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "65559fd3edc33cb0fd24ec92874c763fa5f68e3e";
-    hash = "sha256-SLfwFGOcmlZIUqlSSMk7dEEUZQbKqPMidknS3vtFzPo=";
+    rev = "213f300c234499e580b139e18321f7ce989d0bae";
+    hash = "sha256-tpIaEus7E9ELs+GBNBEklzADtjaPETuxYtzZqQhwMCI=";
   };
 
   meta = {
