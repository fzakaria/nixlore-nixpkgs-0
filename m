From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: 0.69.0 -> 0.70.0
Date: Thu, 26 Nov 2026 14:47:09 +0000
Message-ID: <593668.patch.4fa25ffac2fa@nixpkgs.nixlore.dev>
In-Reply-To: <593668@nixpkgs.nixlore.dev>
References: <593668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593668/commits/4fa25ffac2faa070989823a925a4a66bf46cb2a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-space-program/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index 0fd68a40b776..80300f6b2342 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,14 +7,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.69.0";
+  version = "0.70.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CN86DKYxzvRzSu6ehz+hYAFRzjiTQtFYaQGHM2OIOjA=";
+    hash = "sha256-j0GBzW6Yz7e2I7LPdjj5c56vlF6FCQ1sIqQ3lEZw2xg=";
   };
 
   vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
