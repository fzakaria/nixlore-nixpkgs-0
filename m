From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-enhance: 0.7.2 -> 0.8.0
Date: Fri, 02 Oct 2026 20:44:35 +0000
Message-ID: <569575.patch.0bf87bcbf70c@nixpkgs.nixlore.dev>
In-Reply-To: <569575@nixpkgs.nixlore.dev>
References: <569575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569575/commits/0bf87bcbf70cdbd8c59da997160eab82daed854a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-enhance/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-enhance/package.nix b/pkgs/by-name/gh/gh-enhance/package.nix
index 968c628e75cb..04b965bc6dd2 100644
--- a/pkgs/by-name/gh/gh-enhance/package.nix
+++ b/pkgs/by-name/gh/gh-enhance/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "gh-enhance";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "dlvhdr";
     repo = "gh-enhance";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-n75RASNnuGNSwzCZlag4qHFnNswTVbjRmbM3yrB6GVg=";
+    hash = "sha256-NydqnXj8nd5fgPgdwFcAmtd5kbcJXOqScm51fW5DES0=";
   };
 
-  vendorHash = "sha256-ZMocJFBRMB7gddQaSeR/Sa1A0OL5WDsxmOl8w5yUZh0=";
+  vendorHash = "sha256-gPs05ByMdsfjjY4rVp8UYX9OkfJ1BkUl4ywiFIBen8w=";
 
   ldflags = [
     "-s"
