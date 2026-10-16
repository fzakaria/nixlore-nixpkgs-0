From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: 1.12.3 -> 1.12.4
Date: Fri, 16 Oct 2026 21:40:02 +0000
Message-ID: <575000.patch.d06a43039966@nixpkgs.nixlore.dev>
In-Reply-To: <575000@nixpkgs.nixlore.dev>
References: <575000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575000/commits/d06a43039966dc2261af69b4d70fa8b30f25f419
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
(cherry picked from commit f66cc68b69e94d82bffd295536f63b23d67fd30e)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index e86a35a19a00..20a110697198 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,11 +9,11 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
-  version = "1.12.3";
+  version = "1.12.4";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
-    hash = "sha256-CTQ/z9ighdq443RftWjg6xbJKErWNkB9L7y/z+qLN4g=";
+    hash = "sha256-sjbxUq21Q/tuSpTycbhzzcDUjVcPhrG9BENfhYQ/RSc=";
   };
 
   configureFlags = lib.optionals withAcme [
