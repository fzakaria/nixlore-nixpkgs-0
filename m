From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: fix darwin build
Date: Mon, 03 Aug 2026 09:55:01 +0000
Message-ID: <548742.patch.6760600663f8@nixpkgs.nixlore.dev>
In-Reply-To: <548742@nixpkgs.nixlore.dev>
References: <548742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548742/commits/6760600663f84dc9c11392ce94a48473e520fe35
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index ab9bcafde919..e41cc6968fb2 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -137,7 +137,7 @@ let
       appname
       meta
       ;
-    sourceRoot = "${appname}.app";
+    sourceRoot = "Obsidian ${version}-universal/${appname}.app";
     nativeBuildInputs = [
       makeWrapper
       _7zz
