From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-doc: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:46:52 +0000
Message-ID: <492168.patch.1e143fbc70b2@nixpkgs.nixlore.dev>
In-Reply-To: <492168@nixpkgs.nixlore.dev>
References: <492168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492168/commits/1e143fbc70b23ad33927eb1cf531c9c2a4bdcea1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/htmldocs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/htmldocs.nix b/pkgs/os-specific/linux/kernel/htmldocs.nix
index af43f3162783..5f5ce7c94e8c 100644
--- a/pkgs/os-specific/linux/kernel/htmldocs.nix
+++ b/pkgs/os-specific/linux/kernel/htmldocs.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
       tools/net/ynl/pyynl/ynl_gen_rst.py
   '';
 
-  FONTCONFIG_FILE = makeFontsConf {
+  env.FONTCONFIG_FILE = makeFontsConf {
     fontDirectories = [ ];
   };
 
