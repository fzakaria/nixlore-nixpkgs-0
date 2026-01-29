From: "Elliot Cameron" <camerone@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decktape: include version in outpath
Date: Thu, 29 Jan 2026 18:26:30 +0000
Message-ID: <485101.patch.7c101e127ff5@nixpkgs.nixlore.dev>
In-Reply-To: <485101@nixpkgs.nixlore.dev>
References: <485101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485101/commits/7c101e127ff56db42549d191127200b7f8025389
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decktape/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
index 6ab216c334fd..c0c5e5129a93 100644
--- a/pkgs/by-name/de/decktape/package.nix
+++ b/pkgs/by-name/de/decktape/package.nix
@@ -5,7 +5,7 @@
   chromium,
 }:
 buildNpmPackage rec {
-  name = "decktape";
+  pname = "decktape";
   version = "3.15.0";
 
   src = fetchFromGitHub {
