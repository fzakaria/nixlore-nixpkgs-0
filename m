From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-ui-server: 2.57.0 -> 2.58.1
Date: Tue, 10 Nov 2026 03:12:49 +0000
Message-ID: <585886.patch.9b41d263a653@nixpkgs.nixlore.dev>
In-Reply-To: <585886@nixpkgs.nixlore.dev>
References: <585886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585886/commits/9b41d263a653df8feba656c80045b8b7191df350
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-ui-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
index 5cd51c87d69d..14a4bb9d4e22 100644
--- a/pkgs/by-name/te/temporal-ui-server/package.nix
+++ b/pkgs/by-name/te/temporal-ui-server/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-ui-server";
-  version = "2.57.0";
+  version = "2.58.1";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "ui-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KOEjlsHmf62/F6+xPO6YwjjsgAvsdn7XmCGEEq1N68c=";
+    hash = "sha256-yK81GQA5ay6FKtMTmKxksEvF6y0Hpe8xzW+Cura1hlI=";
   };
 
-  vendorHash = "sha256-CSa+u1QqajrmgazTVmH4v/9yyxuqbXvflb27sOESNNg=";
+  vendorHash = "sha256-h9hxEaINz5sEVpdYEKpTrgOfPFn+h87FpvBh76Y8R+I=";
 
   postInstall = ''
     mv $out/bin/server $out/bin/temporal-ui-server
