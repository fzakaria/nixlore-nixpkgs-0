From: "RogueOneEcho" <Um9ndWVPbmVFY2hv@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: 14.7.1.2 -> 14.8.1
Date: Sun, 11 Oct 2026 14:19:56 +0000
Message-ID: <572831.patch.1209f6da663c@nixpkgs.nixlore.dev>
In-Reply-To: <572831@nixpkgs.nixlore.dev>
References: <572831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572831/commits/1209f6da663c3621b2291ea9665c9141ebf9ea65
X-GitHub-Login: RogueOneEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/sox_ng/sox_ng/src/tag/sox_ng-14.8.1/ChangeLog
---
 pkgs/by-name/so/sox_ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index a94ec98e06c9..cf6874c22518 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sox";
-  version = "14.7.1.2";
+  version = "14.8.1";
 
   src = fetchFromCodeberg {
     owner = "sox_ng";
     repo = "sox_ng";
     tag = "sox_ng-${finalAttrs.version}";
-    hash = "sha256-yIebX0a/fbpr/NMgiK+gjDPNValf3gITpxDSJAc6eAw=";
+    hash = "sha256-dCpYG9iUS374cedXk2dSO8N4qifLCXqlXfoiyJsxMIo=";
   };
 
   strictDeps = true;
