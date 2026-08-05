From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_yaziPlugins.clipboard:_0-unstable-2026-07-19_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-05?=
Date: Wed, 05 Aug 2026 17:26:32 +0000
Message-ID: <549600.patch.71f7d08e1bc7@nixpkgs.nixlore.dev>
In-Reply-To: <549600@nixpkgs.nixlore.dev>
References: <549600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549600/commits/71f7d08e1bc7adf2246f54b570119e5a9f3e5ed2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/clipboard.yazi/compare/d4d19ea45836f279c0b99e1d234fe5ce4a154e4b...0f4982a65ef5f249c08dd4a3d335d179694c4f9b
---
 pkgs/by-name/ya/yazi/plugins/clipboard/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
index 7480109f824c..b6b50e99b7ba 100644
--- a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "clipboard.yazi";
-  version = "0-unstable-2026-07-19";
+  version = "0-unstable-2026-08-05";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "clipboard.yazi";
-    rev = "d4d19ea45836f279c0b99e1d234fe5ce4a154e4b";
-    hash = "sha256-fawprH1+WysMcERWdCtgWulSHo4Pmu3eLLHbnKwvkIM=";
+    rev = "0f4982a65ef5f249c08dd4a3d335d179694c4f9b";
+    hash = "sha256-hDNjQ0h3LOjgOb+1rf8bVbZYA9y6p8wGZsjFjfiLm8w=";
   };
 
   meta = {
