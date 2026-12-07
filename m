From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3proxy: 1.0.4 -> 1.0.5
Date: Mon, 07 Dec 2026 23:49:22 +0000
Message-ID: <599012.patch.1f087b355305@nixpkgs.nixlore.dev>
In-Reply-To: <599012@nixpkgs.nixlore.dev>
References: <599012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599012/commits/1f087b3553055c4cb0a15b0fbdaabe66f392b43f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/3proxy/3proxy/compare/1.0.4...1.0.5
(cherry picked from commit 73d54f7c3b5794b2556c6c37807fe8b22af1f98e)
---
 pkgs/by-name/_3/_3proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index f7bf2bc5776e..a5aba024a48e 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "3proxy";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "3proxy";
     repo = "3proxy";
     tag = finalAttrs.version;
-    sha256 = "sha256-E6tKBr1eOLuKJhcuC2V4ymePXQc0qrO1RHF91JYkNUE=";
+    hash = "sha256-5ORUknG8lJPoEl06lb50yvgQFN6tra/lUlPMWwq54qA=";
   };
 
   buildInputs = [
