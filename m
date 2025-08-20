From: "guttermonk" <guttermonk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Wed, 20 Aug 2025 01:21:46 +0000
Message-ID: <435142.patch.b2782b4176d0@nixpkgs.nixlore.dev>
In-Reply-To: <435142@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142/commits/b2782b4176d0774847cbc0b0ed7b1b3793510ea7
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix
---
 pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
index 5b76e3294a2a..797645ef1cbf 100644
--- a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
@@ -10,15 +10,15 @@ mkYaziPlugin {
   src = fetchFromGitHub {
     owner = "uhs-robert";
     repo = "recycle-bin.yazi";
-    rev = "3f36069567b4602f841f2377c5f182f9a2480dea";
-    hash = "sha256-1z92wbadcnljj019b1r89l38zyd0nnpm22m269502drbj65grlkz";
+    rev = "52f6fe08f5f42cbae56d8c46abc368560e1e2d6e";
+    hash = "sha256-krZAbL7JRRvJbT+23C6fw8Zbav+8I+bvIFAYrpeNuhw=";
   };
 
   meta = {
-    description = "A Recycle Bin for Yazi with browse, restore, and cleanup capabilities";
+    description = "Recycle Bin for Yazi with browse, restore, and cleanup capabilities";
     homepage = "https://github.com/uhs-robert/recycle-bin.yazi";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ guttermonk ];
     platforms = lib.platforms.linux;
   };
 }
