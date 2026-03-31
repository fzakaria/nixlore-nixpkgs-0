From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: fix missing startupwmclass
Date: Tue, 31 Mar 2026 17:16:22 +0000
Message-ID: <505407.patch.a00dd3f20939@nixpkgs.nixlore.dev>
In-Reply-To: <505407@nixpkgs.nixlore.dev>
References: <505407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505407/commits/a00dd3f20939e255428b7077a7667362de18749c
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index e7c079d253e5..b47a13d9b6fa 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -60,6 +60,7 @@ let
     exec = "obsidian %u";
     categories = [ "Office" ];
     mimeTypes = [ "x-scheme-handler/obsidian" ];
+    startupWMClass = "obsidian";
   };
 
   linux = stdenv.mkDerivation {
