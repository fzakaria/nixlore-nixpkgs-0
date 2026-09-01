From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] github-desktop: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:16 +0000
Message-ID: <558890.patch.9dfa70893ff1@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/9dfa70893ff1084605b6eca63f8738bd7b2772ba
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index 12ca444aa79a..192b9cfbf29c 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -17,7 +17,7 @@
   nodejs,
   pkg-config,
   python3,
-  typescript,
+  typescript_5,
   zip,
 
   gnome-keyring,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
     # desktop-notifications build doesn't pick up tsc from node_modules for some reason
-    typescript
+    typescript_5
     zip
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
