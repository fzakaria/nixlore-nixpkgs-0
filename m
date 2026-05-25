From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xleak: 0.2.5 -> 0.2.6
Date: Mon, 25 May 2026 19:44:04 +0000
Message-ID: <524164.patch.035848a217ee@nixpkgs.nixlore.dev>
In-Reply-To: <524164@nixpkgs.nixlore.dev>
References: <524164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524164/commits/035848a217ee2b409b20e647f33a57a9e797226c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xleak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xl/xleak/package.nix b/pkgs/by-name/xl/xleak/package.nix
index 3b0ae94a282f..35ff99729e63 100644
--- a/pkgs/by-name/xl/xleak/package.nix
+++ b/pkgs/by-name/xl/xleak/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xleak";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "bgreenwell";
     repo = "xleak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5amFyNI1cfTu9b5PV7/n4XIXZbFoSnaTyZo7oPpDQL4=";
+    hash = "sha256-+w03XXQVsoMjsrdmw/+2umB3/aq/Nhisxcdi01v1xDY=";
   };
 
-  cargoHash = "sha256-FkSpMwkrnibOWAPbrE9Pycxc4To5jFHbma8YKGgXWSU=";
+  cargoHash = "sha256-ct03BgNozJUERq9pqOw/igVk8wWmqSV4JQ2ysNyH7mk=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
