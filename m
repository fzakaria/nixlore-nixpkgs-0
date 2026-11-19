From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink1-tool: 2.5.0 -> 2.6.0
Date: Thu, 19 Nov 2026 23:39:38 +0000
Message-ID: <590665.patch.876655510eb6@nixpkgs.nixlore.dev>
In-Reply-To: <590665@nixpkgs.nixlore.dev>
References: <590665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590665/commits/876655510eb64ee6da415e47d270dd12538da6d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blink1-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blink1-tool/package.nix b/pkgs/by-name/bl/blink1-tool/package.nix
index 36ddfee0a476..e9fb605b8a45 100644
--- a/pkgs/by-name/bl/blink1-tool/package.nix
+++ b/pkgs/by-name/bl/blink1-tool/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blink1";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "todbot";
     repo = "blink1-tool";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-i3DtDPAKvJ53HTgNnnf2iSGmayxg/++Kk3/4cEnD+Sk=";
+    hash = "sha256-jcx6cvq9fpwkHa6qTOOiXgzl09vVw23kXo8IYeAx9TI=";
   };
 
   postPatch = ''
