From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliphist: 0.6.1 -> 0.7.0
Date: Sat, 11 Oct 2025 21:22:42 +0000
Message-ID: <451138.patch.8b035c0688f3@nixpkgs.nixlore.dev>
In-Reply-To: <451138@nixpkgs.nixlore.dev>
References: <451138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451138/commits/8b035c0688f359f781581fce459f9f7a41c03fcb
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sentriz/cliphist/releases/tag/v0.7.0
Diff: https://github.com/sentriz/cliphist/compare/v0.6.1...v0.7.0
---
 pkgs/by-name/cl/cliphist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliphist/package.nix b/pkgs/by-name/cl/cliphist/package.nix
index 9a2f1ceb3ede..5fa6d02cb331 100644
--- a/pkgs/by-name/cl/cliphist/package.nix
+++ b/pkgs/by-name/cl/cliphist/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "cliphist";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "sentriz";
     repo = "cliphist";
     tag = "v${version}";
-    hash = "sha256-tImRbWjYCdIY8wVMibc5g5/qYZGwgT9pl4pWvY7BDlI=";
+    hash = "sha256-y4FSl/Bj80XqCR0ZwjGEkqYUIF6zJHrYyy01XPFlzjU=";
   };
 
-  vendorHash = "sha256-gG8v3JFncadfCEUa7iR6Sw8nifFNTciDaeBszOlGntU=";
+  vendorHash = "sha256-4XyDLOJHdre/1BpjgFt/W6gOlPOvKztE+MsbwE3JAaQ=";
 
   postInstall = ''
     cp ${src}/contrib/* $out/bin/
