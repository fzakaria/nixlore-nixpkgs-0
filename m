From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whosthere: 0.8.3 -> 0.9.0
Date: Thu, 19 Nov 2026 08:42:54 +0000
Message-ID: <590281.patch.63e75cf6783a@nixpkgs.nixlore.dev>
In-Reply-To: <590281@nixpkgs.nixlore.dev>
References: <590281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590281/commits/63e75cf6783a4233179c622831691e926f1a16c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whosthere/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whosthere/package.nix b/pkgs/by-name/wh/whosthere/package.nix
index 4ec87b920b67..2885fdb41dc3 100644
--- a/pkgs/by-name/wh/whosthere/package.nix
+++ b/pkgs/by-name/wh/whosthere/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "whosthere";
-  version = "0.8.3";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "ramonvermeulen";
     repo = "whosthere";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q/ztOqaGONMZKQwTpwyr8/ThZxDfQVLPXHrjk1IMWsU=";
+    hash = "sha256-+lGDvjzHQxi4z0YD86UKlv6E+BTJJNkMjir+bzpjM2E=";
   };
 
-  vendorHash = "sha256-qVUJZkf9mUOn+9zWDSlRw6mosgQ7TetqpIk2SpYrdCs=";
+  vendorHash = "sha256-zQu0RK9pHCJGThbPH9u1OuaicNlBXr0I94htrzFwvkg=";
 
   nativeBuildInputs = [
     installShellFiles
