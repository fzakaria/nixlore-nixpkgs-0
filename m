From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-enhance: 0.8.0 -> 0.8.1
Date: Sun, 11 Oct 2026 04:40:03 +0000
Message-ID: <572688.patch.99d77d6954e5@nixpkgs.nixlore.dev>
In-Reply-To: <572688@nixpkgs.nixlore.dev>
References: <572688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572688/commits/99d77d6954e5318ad9e12006c37d252078392ef9
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-enhance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-enhance/package.nix b/pkgs/by-name/gh/gh-enhance/package.nix
index 04b965bc6dd2..d887a78ea0fe 100644
--- a/pkgs/by-name/gh/gh-enhance/package.nix
+++ b/pkgs/by-name/gh/gh-enhance/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "gh-enhance";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "dlvhdr";
     repo = "gh-enhance";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NydqnXj8nd5fgPgdwFcAmtd5kbcJXOqScm51fW5DES0=";
+    hash = "sha256-W7EyYi/Ycyu9WcWxPexJJTGkcHWveY4xsySfEZKy5/c=";
   };
 
   vendorHash = "sha256-gPs05ByMdsfjjY4rVp8UYX9OkfJ1BkUl4ywiFIBen8w=";
