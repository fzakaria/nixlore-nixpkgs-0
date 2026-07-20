From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phel: 0.45.1 -> 0.50.0
Date: Mon, 20 Jul 2026 21:59:34 +0000
Message-ID: <543988.patch.043a4fd5a643@nixpkgs.nixlore.dev>
In-Reply-To: <543988@nixpkgs.nixlore.dev>
References: <543988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543988/commits/043a4fd5a643b9ebeb993f409c062316f6929334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phel/package.nix b/pkgs/by-name/ph/phel/package.nix
index 90886869446b..141f329dbc57 100644
--- a/pkgs/by-name/ph/phel/package.nix
+++ b/pkgs/by-name/ph/phel/package.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phel";
-  version = "0.45.1";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "phel-lang";
     repo = "phel-lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+4sseXsHXnOYC4I6ntDdloPYxhrusVT5D7S6h/NWdCs=";
+    hash = "sha256-bR1UwwtJZj4ja5PJKp4M4p1PDVBx5cDqASIhvuv3xJI=";
   };
 
-  vendorHash = "sha256-GYBriug9CmIsZkyG1xEmqyu1K3NDiskDnxeHWIZzM7o=";
+  vendorHash = "sha256-b2L4kr70QLTp9g01ChnutYT4IPZOvfGithhg1OAnN0k=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
