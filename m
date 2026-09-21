From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_yaziPlugins.zoom:_0-unstable-2026-09-09_=E2=86=92_0?= =?utf-8?q?-unstable-2026-09-18?=
Date: Mon, 21 Sep 2026 18:37:21 +0000
Message-ID: <565620.patch.ad22b4784fff@nixpkgs.nixlore.dev>
In-Reply-To: <565620@nixpkgs.nixlore.dev>
References: <565620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565620/commits/ad22b4784fff36315189dfc1c962e91045c6c76a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/65255958371798cb82643f08ce739a1affc21f07...f703392df78b5fba5e8f9f1ad0b1cb6d3def9736
---
 pkgs/by-name/ya/yazi/plugins/zoom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/zoom/default.nix b/pkgs/by-name/ya/yazi/plugins/zoom/default.nix
index fc6c006074fb..10ae2697fc1c 100644
--- a/pkgs/by-name/ya/yazi/plugins/zoom/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/zoom/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "zoom.yazi";
-  version = "0-unstable-2026-09-09";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "65255958371798cb82643f08ce739a1affc21f07";
-    hash = "sha256-QVGXSvkSF7U/mo3iVywxyF/Xj5aXD+wtKGBtXzdQyqo=";
+    rev = "f703392df78b5fba5e8f9f1ad0b1cb6d3def9736";
+    hash = "sha256-O1yYAhsf7xMqUrTTSLac06WSxCvUQqedH3DWqGwn/Ok=";
   };
 
   meta = {
